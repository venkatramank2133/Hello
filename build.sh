#!/bin/bash
set +e
echo y | buildozer -v android debug
SDK=$(find ~/.buildozer -name sdkmanager | head -1)
echo "SDKMANAGER=$SDK"
yes | $SDK --licenses
yes | $SDK "build-tools;35.0.0"
ls ~/.buildozer/android/platform/android-sdk/build-tools/
echo y | buildozer -v android debug
