#!/usr/bin/env bash
# Run once after `cap add android`: camera permission (proof photos) + portrait lock.
set -e
M=android/app/src/main/AndroidManifest.xml
grep -q 'android.permission.CAMERA' $M || sed -i 's#<uses-permission android:name="android.permission.INTERNET" />#<uses-permission android:name="android.permission.INTERNET" />\n    <uses-permission android:name="android.permission.CAMERA" />\n    <uses-feature android:name="android.hardware.camera" android:required="false" />#' $M
grep -q 'screenOrientation' $M || sed -i 's#<activity#<activity android:screenOrientation="portrait"#' $M
echo "Manifest updated"
