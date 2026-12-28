# File Transfer App

![img](android/res/mipmap-hdpi/ic_launcher.webp)

A *minimal* and fast cross‑platform file transfer tool for **Android** and **Desktop** on the same local network.

## Key Features

- **Automatic peer discovery**: No manual IP entry or QR codes
- **Cross‑platform**: Android, Windows desktop, Linux desktop, MacOS desktop
- Integrates into the **Android share menu / send menu** for easy file sending.
  The file transfer app will appear as an option when sharing files from other apps

Please note that currently **no encryption** is implemented by design - use only on trusted local networks.
If you want encryption, consider encrypting files before sending (e.g. encrypted Zip/7z archives).

The transferred file data and metadata is protected with a strong checksum to ensure integrity and detect corruption during network transfer.

Transfer over the Internet is not supported and will never be supported, as this app is designed for local network file transfers only.

## Why not use one of the many other solutions?

Many other solutions are either very complex, require manual setup, are slow, or are complicated to use.
This project aims to provide a simple, fast, user-friendly alternative that works seamlessly across platforms without the need for manual configuration.

If you need features other than simple file transfer between two devices, there are many other great apps available that may suit your needs better. This project is focused on simplicity and ease of use for basic file transfers on local networks.

### Alternative solutions include:

- **KDE Connect**: File sharing, remote control, encryption, and much more.
- **SMB / Windows File Sharing**: Network file sharing protocol, but requires manual setup and is not user-friendly for non-technical users.
  And typically not usable with the Android share menu.
- **Bluetooth file transfer**: Built into most devices, but can be slow and unreliable for large files.

## Building and installing

### Pre-built executables for Android, Windows, MacOS

Go to the
[Github-Actions CI workflow](https://github.com/mbuesch/transfer/actions/workflows/ci.yml)
and pick the latest successful run to download the pre-built artifacts for your platform.

### Install Rust

Get and install the latest stable Rust version from [https://rust-lang.org/](https://rust-lang.org/).

### Desktop (Linux)

Build the application for desktop Linux:

```sh
./desktop-build.sh
```

The built application executable binary is `transfer-desktop-linux-x64`.
You can run it directly; typically by double-clicking it.
Or you can put it anywhere you like, e.g. in your home directory or in `/usr/local/bin` for system-wide access.

### Desktop (Windows)

Build the application for desktop Windows:

Double click on `desktop-build.cmd` to run the build script.
The built application executable binary is `transfer-desktop-windows-x64.exe`.
You can run it directly; typically by double-clicking it.

### Desktop (MacOS)

Build the application for desktop MacOS:

Double click on `desktop-build-macos.sh` to run the build script.
The built application executable binary is `Transfer.app`.
You can run it directly; typically by double-clicking it.

### Android

If you do not want to build the app yourself, you can download the latest APK from
[Github CI](https://github.com/mbuesch/transfer/actions/workflows/ci.yml).
Pick the latest successful run from the `main` branch and download the `transfer-android-app-aarch64` artifact.
The provided APK is meant for ADB (USB) sideloading.
Proceed with `android-install.sh` from that artifact (see below) for sideloading.

Note that the APK is signed with a debug key and is only provided on a best-effort basis.
It should work properly, but it's not regularly tested.
If there are problems with the pre-built APK, please file an issue.

### If you want to build the app yourself, follow these steps

First install [Rust](https://www.rust-lang.org/tools/install) on the build PC (Linux).

Before running the Android build script, ensure you have the Android NDK and SDK installed and properly configured on the build PC.
The easiest way to get them is to install
[Android Studio](https://developer.android.com/studio),
and use the
[Dioxus install tutorial](https://dioxuslabs.com/learn/0.7/guides/platforms/mobile).
For the build script to work, you need to set the some environment variables to point to your Android NDK and SDK installations.

```sh
# Set this to the path of your Android SDK installation.
export ANDROID_HOME="$HOME/Android/Sdk"

# Set this to the path of your Android NDK installation.
# Adjust the VERSION part to match the installed NDK version.
export ANDROID_NDK_HOME="$HOME/Android/Sdk/ndk/VERSION"

# Add Android SDK platform-tools to PATH for ADB access.
export PATH="$HOME/Android/Sdk/platform-tools/:$PATH"
```

On the build PC (Linux) run the provided script to build the Android packages:

```sh
./android-build.sh
```

For 32-bit ARM devices, run `./android-build-32bit.sh` instead.

Install the generated APK on your Android device (via ADB sideloading).
Plug in your Android device, ensure Developer Mode, USB debugging and Sideloading are enabled, and run:

```sh
./android-install.sh
```

For 32-bit ARM devices, run `./android-install-32bit.sh` instead.

## Firewall / Ports

If you have a firewall or router that restricts incoming and/or outgoing connections on your network, you may need to allow the application to communicate through the firewall.

Open the following ports (incoming and outgoing) on each device to allow operation on a local network:

- **UDP port 42300** (for discovery): Used for automatic peer discovery.
  - Allow inbound UDP 42300 to receive discovery packets.
  - Allow outbound UDP to 42300 for sending broadcasts/multicasts.

- **TCP port 42301** (for file transfer): Used for actual file transfers.
  - Allow inbound TCP 42301 to receive incoming transfers.
  - Outbound connections use an ephemeral port on the sender side. Typically, your firewall will already allow that.

Open these ports for IPv4 and/or IPv6 as needed.
This app can operate on both IPv4 or IPv6 or dual-stack networks.

IPv4 discovery uses broadcast; IPv6 discovery uses link-local multicast.
Some networks block broadcast or multicast.
Ensure that these are allowed on your LAN and router if discovery fails.

## Security Notes

- This project deliberately does **not** encrypt traffic.
- Only run on trusted, private networks (e.g., home LAN).

## Future Plans

- Use **DH key exchange** to derive a shared secret for transparent symmetric encryption.
  This would work without any user interaction (important) and would improve security.
- Additionally, it might be a good idea to add an option for a builtin simple **password based encryption** (mix with the DH-key exchange shared secret).
  Just a simple password that both sender and receiver enter to encrypt/decrypt the file data.
- Make the app available in **Play Store**.
  I need your help for that.
  Please get in contact with me, if you are interested in becoming an tester for the app to get it registered in the Play Store.
- Desktop: Add the option for this app to be always-on and sit in the **system tray** waiting for new connections and popping-up on new connections.
  Provide systemd user service files for that.

## License

This application is AI generated with heavy manual modifications by
**Michael Büsch** <m@bues.ch>

Licensed under the Apache License version 2.0 or alternatively MIT or alternatively feel free to do whatever you want with this software without restriction.

If you want to redistribute this software with major modifications, I would like to ask you kindly to remove my name from the source code, the documentation, the build scripts and any other files beforehand. This is not an additional restriction to the licenses, but just a personal appeal.
