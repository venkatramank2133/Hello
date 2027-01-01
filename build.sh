#!/bin/bash
set +e
echo "STEP1 SDK DOWNLOAD"
mkdir -p ~/.buildozer/android/platform/android-sdk/cmdline-tools
cd /tmp
python3 -c "import urllib.request; urllib.request.urlretrieve('https://dl.google.com/android/repository/commandlinetools-linux-11076708_latest.zip','sdk.zip')"
python3 -m zipfile -e sdk.zip .
mv cmdline-tools ~/.buildozer/android/platform/android-sdk/cmdline-tools/latest
chmod -R +x ~/.buildozer/android/platform/android-sdk/cmdline-tools/latest/bin
ln -s ~/.buildozer/android/platform/android-sdk/cmdline-tools/latest ~/.buildozer/android/platform/android-sdk/tools
SDK=~/.buildozer/android/platform/android-sdk/cmdline-tools/latest/bin/sdkmanager
yes | $SDK --licenses
yes | $SDK "platform-tools" "platforms;android-33" "build-tools;35.0.0"
echo "STEP2 SDK READY"
ls ~/.buildozer/android/platform/android-sdk/build-tools/
cd /home/user/hostcwd
echo y | buildozer -v android debug
echo "STEP3 DONE"
ls bin/
