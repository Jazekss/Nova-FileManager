import 'package:flutter/material.dart';

import '../../core/models/file_entry.dart';
import '../../features/text_editor/presentation/text_editor_screen.dart';
import 'presentation/audio_player_screen.dart';
import 'presentation/image_viewer_screen.dart';
import 'presentation/video_player_screen.dart';

/// Routes media and text files to the built-in viewers/players/editor.
class MediaRouter {
  MediaRouter._();

  static const _image = {
    'jpg',
    'jpeg',
    'png',
    'gif',
    'webp',
    'bmp',
    'heic',
    'heif',
    'avif',
  };
  static const _audio = {
    'mp3',
    'flac',
    'wav',
    'ogg',
    'oga',
    'm4a',
    'aac',
    'opus',
  };
  static const _video = {'mp4', 'mkv', 'avi', 'mov', 'webm', '3gp', 'm4v'};
  static const _text = {
    'txt',
    'md',
    'log',
    'csv',
    'tsv',
    'json',
    'xml',
    'html',
    'htm',
    'css',
    'js',
    'mjs',
    'ts',
    'php',
    'py',
    'dart',
    'java',
    'kt',
    'kts',
    'c',
    'h',
    'cpp',
    'cc',
    'cs',
    'go',
    'rs',
    'swift',
    'sh',
    'bat',
    'ps1',
    'ini',
    'cfg',
    'conf',
    'properties',
    'yaml',
    'yml',
    'toml',
    'env',
    'sql',
    'gradle',
    'gitignore',
    'gradle.kts',
    'rb',
    'lua',
    'pl',
  };

  static bool isImage(FileEntry e) =>
      !e.isDirectory && _image.contains(e.extension);
  static bool isAudio(FileEntry e) =>
      !e.isDirectory && _audio.contains(e.extension);
  static bool isVideo(FileEntry e) =>
      !e.isDirectory && _video.contains(e.extension);
  static bool isText(FileEntry e) =>
      !e.isDirectory && _text.contains(e.extension);

  /// Photo, video or audio — what the eye button in selection mode opens.
  static bool isMedia(FileEntry e) => isImage(e) || isVideo(e) || isAudio(e);

  static bool canHandle(FileEntry e) =>
      isImage(e) || isAudio(e) || isVideo(e) || isText(e);

  /// Opens the file in the matching built-in viewer.
  /// [images] should contain sibling image paths for swipe navigation.
  /// [onActions] — when given, the image viewer shows a "⋮" button that
  /// pops the viewer and invokes the callback (used to open the file's
  /// context menu from the file list); it gets the photo on screen.
  /// [isSelected] + [onToggleSelect] add a tick to the image viewer, so
  /// photos can be picked while swiping through them.
  static Future<void> open(
    BuildContext context,
    FileEntry entry, {
    List<String>? images,
    void Function(String path)? onActions,
    bool Function(String path)? isSelected,
    void Function(String path)? onToggleSelect,
  }) async {
    if (isImage(entry)) {
      final list = images ?? [entry.path];
      await Navigator.of(context).push(
        MaterialPageRoute<void>(
          builder: (_) => ImageViewerScreen(
            images: list,
            initialIndex: list.indexOf(entry.path).clamp(0, list.length - 1),
            onActions: onActions,
            isSelected: isSelected,
            onToggleSelect: onToggleSelect,
          ),
        ),
      );
    } else if (isAudio(entry)) {
      await Navigator.of(context).push(
        MaterialPageRoute<void>(
          builder: (_) => AudioPlayerScreen(path: entry.path),
        ),
      );
    } else if (isVideo(entry)) {
      await Navigator.of(context).push(
        MaterialPageRoute<void>(
          builder: (_) => VideoPlayerScreen(path: entry.path),
        ),
      );
    } else if (isText(entry)) {
      await Navigator.of(context).push(
        MaterialPageRoute<void>(
          builder: (_) => TextEditorScreen(path: entry.path),
        ),
      );
    }
  }
}
