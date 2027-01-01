#!/bin/bash
set +e
echo "STEP1 START"
(echo y | buildozer -v android debug)
echo "STEP2 AFTER FIRST BUILD"
SDK=$(find ~/.buildozer -name sdkmanager | head -1)
echo "SDKMANAGER=$SDK"
yes | $SDK --licenses
yes | $SDK "build-tools;35.0.0"
echo "STEP3 INSTALLED"
ls ~/.buildozer/android/platform/android-sdk/build-tools/
echo y | buildozer -v android debug
echo "STEP4 DONE"
