#!/usr/bin/env bash
# Builds Nova into BUILDS/. Usage: scripts/build.sh [android|windows|all]
# Prints only OK lines or the first errors; full logs: scripts/logs/.
cd "$(dirname "$0")/.." || exit 1
ROOT=$PWD; what=${1:-all}; day=$(date +%F)
ver=$(sed -n 's/^version: \([0-9.]*\)+.*/\1/p' pubspec.yaml)
mkdir -p BUILDS scripts/logs
fail() { echo "FAIL $1"; grep -aiE "error|FAILURE|wrong|exception" "$2" | head -20; }
android() {
  local log=$ROOT/scripts/logs/android.log a f
  flutter build apk --release --split-per-abi >"$log" 2>&1 || { fail android "$log"; return 1; }
  for a in arm64-v8a armeabi-v7a; do
    f=BUILDS/NovaFileManager_${ver}_android-${a}_$day.apk
    cp "build/app/outputs/flutter-apk/app-$a-release.apk" "$f" && echo "OK $f $(du -h "$f" | cut -f1)"
  done
}
windows() {
  local log=$ROOT/scripts/logs/windows.log n=NovaTransfer_${ver}_windows-setup_$day iscc
  cd desktop/nova_transfer || return 1
  flutter build windows --release >"$log" 2>&1 || { fail windows "$log"; return 1; }
  iscc="$LOCALAPPDATA/Programs/Inno Setup 6/ISCC.exe"
  MSYS_NO_PATHCONV=1 "$iscc" "/DAppVersion=$ver" "/F$n" installer.iss >>"$log" 2>&1 || { fail installer "$log"; return 1; }
  echo "OK BUILDS/$n.exe $(du -h "$ROOT/BUILDS/$n.exe" | cut -f1)"
}
rc=0
case $what in
  android) android || rc=1 ;;
  windows) (windows) || rc=1 ;;
  all) (windows) & w=$!; android || rc=1; wait $w || rc=1 ;;
esac
exit $rc
