package dev.nova.nova_file_manager

import android.app.Activity
import android.content.ClipData
import android.content.ComponentName
import android.content.Intent
import android.net.Uri
import android.os.Handler
import android.os.Looper
import android.provider.DocumentsContract
import android.webkit.MimeTypeMap
import androidx.core.content.FileProvider
import io.flutter.plugin.common.MethodChannel
import java.io.File

/// Outgoing sharing: the Android share sheet, Bluetooth directly, and
/// "save to…" through the system document picker (phone storage, SD
/// card, Google Drive and any other storage provider).
class ShareHelper(private val activity: Activity) {
    companion object {
        const val REQ_SAVE_ONE = 4721
        const val REQ_SAVE_MANY = 4722
    }

    private var pendingResult: MethodChannel.Result? = null
    private var pendingPaths: List<String> = emptyList()

    private fun mimeOf(path: String): String =
        MimeTypeMap.getSingleton()
            .getMimeTypeFromExtension(File(path).extension.lowercase())
            ?: "application/octet-stream"

    private fun commonMime(paths: List<String>): String {
        val all = paths.map { mimeOf(it) }.toSet()
        if (all.size == 1) return all.first()
        val major = all.map { it.substringBefore('/') }.toSet()
        return if (major.size == 1) "${major.first()}/*" else "*/*"
    }

    private fun sendIntent(paths: List<String>): Intent {
        val uris = ArrayList(
            paths.map {
                FileProvider.getUriForFile(
                    activity,
                    "${activity.packageName}.fileprovider",
                    File(it),
                )
            },
        )
        val i = if (uris.size == 1) {
            Intent(Intent.ACTION_SEND).putExtra(Intent.EXTRA_STREAM, uris[0])
        } else {
            Intent(Intent.ACTION_SEND_MULTIPLE)
                .putParcelableArrayListExtra(Intent.EXTRA_STREAM, uris)
        }
        i.type = commonMime(paths)
        // The read grant travels with the ClipData — without it some
        // apps get "permission denied" when several files are sent.
        val clip = ClipData.newRawUri("", uris[0])
        for (u in uris.drop(1)) clip.addItem(ClipData.Item(u))
        i.clipData = clip
        i.addFlags(Intent.FLAG_GRANT_READ_URI_PERMISSION)
        return i
    }

    fun shareToApps(paths: List<String>) {
        activity.startActivity(Intent.createChooser(sendIntent(paths), null))
    }

    /// Opens the system Bluetooth sender. Its package name differs
    /// between Android versions and makers, so it is looked up; false
    /// when this phone has none.
    fun shareBluetooth(paths: List<String>): Boolean {
        val i = sendIntent(paths)
        @Suppress("DEPRECATION")
        val target = activity.packageManager.queryIntentActivities(i, 0)
            .map { it.activityInfo }
            .firstOrNull { it.packageName.contains("bluetooth", ignoreCase = true) }
            ?: return false
        i.component = ComponentName(target.packageName, target.name)
        activity.startActivity(i)
        return true
    }

    /// One file → "save as" dialog; several → pick a target folder.
    /// Completes with the number of saved files, or -1 when cancelled.
    fun save(paths: List<String>, result: MethodChannel.Result) {
        pendingResult?.success(-1)
        pendingResult = result
        pendingPaths = paths
        try {
            if (paths.size == 1) {
                val i = Intent(Intent.ACTION_CREATE_DOCUMENT)
                    .addCategory(Intent.CATEGORY_OPENABLE)
                    .setType(mimeOf(paths[0]))
                    .putExtra(Intent.EXTRA_TITLE, File(paths[0]).name)
                activity.startActivityForResult(i, REQ_SAVE_ONE)
            } else {
                activity.startActivityForResult(
                    Intent(Intent.ACTION_OPEN_DOCUMENT_TREE),
                    REQ_SAVE_MANY,
                )
            }
        } catch (e: Exception) {
            pendingResult = null
            throw e
        }
    }

    /// Returns true when the request code belonged to [save].
    fun onActivityResult(request: Int, resultCode: Int, data: Intent?): Boolean {
        if (request != REQ_SAVE_ONE && request != REQ_SAVE_MANY) return false
        val result = pendingResult ?: return true
        val paths = pendingPaths
        pendingResult = null
        val uri = data?.data
        if (resultCode != Activity.RESULT_OK || uri == null) {
            result.success(-1)
            return true
        }
        Thread {
            val main = Handler(Looper.getMainLooper())
            try {
                if (request == REQ_SAVE_ONE) {
                    copyTo(paths[0], uri)
                } else {
                    val dir = DocumentsContract.buildDocumentUriUsingTree(
                        uri,
                        DocumentsContract.getTreeDocumentId(uri),
                    )
                    for (p in paths) {
                        val doc = DocumentsContract.createDocument(
                            activity.contentResolver,
                            dir,
                            mimeOf(p),
                            File(p).name,
                        ) ?: throw java.io.IOException(File(p).name)
                        copyTo(p, doc)
                    }
                }
                main.post { result.success(paths.size) }
            } catch (e: Exception) {
                main.post { result.error("SAVE", e.message, null) }
            }
        }.start()
        return true
    }

    private fun copyTo(path: String, target: Uri) {
        try {
            val out = activity.contentResolver.openOutputStream(target, "w")
                ?: throw java.io.IOException("no output")
            out.use { o -> File(path).inputStream().use { it.copyTo(o) } }
        } catch (e: Exception) {
            // Don't leave a truncated copy that looks complete.
            try {
                DocumentsContract.deleteDocument(activity.contentResolver, target)
            } catch (_: Exception) {
            }
            throw e
        }
    }
}
