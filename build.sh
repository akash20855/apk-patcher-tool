#!/data/data/com.termux/files/usr/bin/bash
set -e

# 1. Prepare directories
mkdir -p res/values build

# 2. Create strings.xml
cat > res/values/strings.xml <<EOF
<resources>
    <string name="app_name">PatchTest</string>
</resources>
EOF

# 3. Create manifest
cat > AndroidManifest.xml <<EOF
<manifest xmlns:android="http://schemas.android.com/apk/res/android"
    package="com.patch.test">
    <application android:label="@string/app_name"/>
</manifest>
EOF

# 4. Compile resources
aapt2 compile res/values/strings.xml -o build/

# 5. Link APK (using Android 33 jar)
aapt2 link -I $ANDROID_HOME/platforms/android-33/android.jar \
    --manifest AndroidManifest.xml \
    -o build/isolated_build.apk \
    build/values_strings.arsc.flat

# 6. Sign APK
apksigner sign --ks ~/patch_test/debug.keystore --ks-pass pass:android \
    --out ~/patch_final.apk build/isolated_build.apk

# 7. Open APK
termux-open ~/patch_final.apk
