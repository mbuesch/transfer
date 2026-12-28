#!/bin/sh
set -e

basedir="$(dirname "$(realpath "$0")")"
cd "$basedir"

case "${1:-aarch64}" in
    aarch64)
        target=aarch64-linux-android
        arch=aarch64
        ;;
    armv7)
        target=armv7-linux-androideabi
        arch=armv7
        ;;
    *)
        echo "Usage: $0 [aarch64|armv7]" >&2
        exit 1
        ;;
esac

export CFLAGS= CXXFLAGS= CPPFLAGS= LDFLAGS= RUSTFLAGS=

# Dioxus reuses the generated Android project across targets.
ANDROID_JNI_LIBS="target/dx/transfer/release/android/app/app/src/main/jniLibs"
case "$arch" in
    aarch64) rm -rf "$ANDROID_JNI_LIBS/armeabi-v7a" ;;
    armv7) rm -rf "$ANDROID_JNI_LIBS/arm64-v8a" ;;
esac
rm -rf "$ANDROID_JNI_LIBS/x86" "$ANDROID_JNI_LIBS/x86_64"

dx build --android --target "$target" --release

ANDROID_APP="target/dx/transfer/release/android/app/app"
ANDROID_RES="$ANDROID_APP/src/main/res"

# The release build has isMinifyEnabled = true, so R8 would rename the
# @JvmStatic methods called by name from Rust via JNI (pickFile, pickFolder,
# getSharedFiles, clearSharedFiles), silently breaking the file pickers.
# Inject our keep rules before invoking Gradle.
cp android/proguard-jni.pro "$ANDROID_APP/proguard-jni.pro"

# dx hardcodes default launcher icons into the Android project and doesn't
# honour [bundle] icon or [android] icon for Android builds.  Work around
# this by overwriting the generated resources and re-running gradle.
cp android/res/drawable/ic_launcher_background.xml         "$ANDROID_RES/drawable/"
cp android/res/drawable-v24/ic_launcher_foreground.xml     "$ANDROID_RES/drawable-v24/"
cp android/res/mipmap-anydpi-v26/ic_launcher.xml           "$ANDROID_RES/mipmap-anydpi-v26/"
cp android/res/mipmap-mdpi/ic_launcher.webp                "$ANDROID_RES/mipmap-mdpi/"
cp android/res/mipmap-hdpi/ic_launcher.webp                "$ANDROID_RES/mipmap-hdpi/"
cp android/res/mipmap-xhdpi/ic_launcher.webp               "$ANDROID_RES/mipmap-xhdpi/"
cp android/res/mipmap-xxhdpi/ic_launcher.webp              "$ANDROID_RES/mipmap-xxhdpi/"
cp android/res/mipmap-xxxhdpi/ic_launcher.webp             "$ANDROID_RES/mipmap-xxxhdpi/"

# Rebuild the release APK with the updated icons.
(
    cd target/dx/transfer/release/android/app
    ./gradlew packageRelease
    ./gradlew bundleRelease
)

cp ./target/dx/transfer/release/android/app/app/build/outputs/apk/release/app-release-unsigned.apk \
   "./transfer-$arch-unsigned.apk"
cp ./target/dx/transfer/release/android/app/app/build/outputs/bundle/release/app-release.aab \
   "./transfer-$arch-unsigned.aab"

APK_UNSIGNED="${APK_UNSIGNED:-transfer-$arch-unsigned.apk}" \
APK_SIGNED="${APK_SIGNED:-transfer-$arch.apk}" \
AAB_UNSIGNED="${AAB_UNSIGNED:-transfer-$arch-unsigned.aab}" \
AAB_SIGNED="${AAB_SIGNED:-transfer-$arch.aab}" \
    ./android-sign.sh

echo
echo "Successfully built Android packages (signed with dev keys):"
echo "  transfer-$arch.apk"
echo "  transfer-$arch.aab"
