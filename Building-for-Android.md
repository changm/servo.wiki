These are preliminary cross-build instructions of Servo for Android.
We can create share object binaries for Android with in-tree Rust compiler.

## Set up toolchain

At first,
We need some android development tools like NDK, SDK and toolchain for cross-compile.
Android NDK can be downloaded from http://developer.android.com/tools/sdk/ndk/index.html .
Android SDK can be downloaded from http://developer.android.com/sdk/index.html .
Install NDK and SDK refer to guideline on the website.

We should setup toolchain from NDK.
Example command to setup standalone tool chain:
```sh   
'ndk root'/build/tools/make-standalone-toolchain.sh --platform=android-14 --install-dir='dir to install' --ndk-dir='ndk dir'
```

Install the Debian packages below.
```sh
sudo apt-get install autoconf2.13 curl libtool ia32-libs
```

## Build Servo
```sh
git clone https://github.com/mozilla/servo.git
cd servo
mkdir -p build && cd build
../configure --target-triples=arm-linux-androideabi --android-cross-path=<Android toolchain path> --android-ndk-path=<Android NDK path> --android-sdk-path=<Android SDK path>
make
```

## Building the Servo Android libraries (and APK file)

```
cd src/platform/android/servo-android-glue/
make all
make with-libs
```

## Installing and running on-device

Installing:
```
cd src/platform/android/servo-android-glue/bin/
adb install ServoAndroid-debug.apk
```

Running:
```
adb shell
export SERVO_URL=http://www.mozilla.com/
am start com.example.ServoAndroid/android.app.NativeActivity
```

Force-stop:
```
adb shell am force-stop com.example.ServoAndroid
```

Uninstall:
```
adb uninstall com.example.ServoAndroid
```

## Debugging on-device

First, you will need to enable debugging in the project files by adding `android:debuggable="true"` to the `application` tag in AndroidManifest.xml and changing the calls to `ndk-build` in Makefile to pass `NDK_DEBUG=1`.

```
cd src/platform/android/servo-android-glue/
~/android-ndk-r9c/ndk-gdb --adb=/Users/larsberg/android-sdk-macosx/platform-tools/adb  --launch=android.app.NativeActivity --verbose
```

To get symbols resolved, you may need to provide additional library paths:
```
set solib-search-path /Users/larsberg/servo-arm/src/platform/android/servo-android-glue/obj/local/armeabi/:/Users/larsberg/servo-arm/src/platform/android/servo-android-glue/libs/armeabi
```

## Important Notices.
- We uses freeglut of android version for window system.
In this case, the application can be executed with android native application, not java app.
The android freeglut has android_main internally and starts program from there so that we should link freeglut functions with rust-freeglut ffi functions to prevent program crash.

- Different to Linux or Mac, on Android, Servo's program entry is in the library, not executable. So we could not execute program with command line arguments. We had hacked the program entry for android. You can set environment argument with 'SERVO_URL' before program beginning to specify URLs to load. example:
```sh
export SERVO_URL=http://github.com/mozilla/servo
```

- Default directories are listed below
```sh
android toolchain path : /opt/ndk_standalone
android NDK path : /opt/android-ndk
android SDK path : /opt/android-sdk
```
You may change these using command line arguments when configure. You can see more 'configure --help'

- Default settings
```sh
default font directory : /system/fonts (in android)
default resource path : /sdcard/servo (in android)
default font configuration : /sdcard/servo/.fcconfig (in android)
default fallback font : Roboto
```