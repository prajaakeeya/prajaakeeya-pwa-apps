# Prajaakeeya PWA Apps

This repository contains the native shell applications (wrappers) for the Prajaakeeya Progressive Web App (PWA), providing a seamless native experience on iOS and Android.

The apps serve as a bridge to the main web platform at [prajaakeeya.org](https://www.prajaakeeya.org).

## Repository Structure

- **`ios/`**: Native iOS application built with Swift using `WKWebView`.
- **`android/`**: Native Android application leveraging Trusted Web Activity (TWA) technology.

## Core Features

- **PWA Wrapper**: Loads the Prajaakeeya PWA as the primary interface.
- **Authentication Support**: Integrated support for Google and Apple authentication.
- **Push Notifications**: (Configurable) Support for Firebase/GCM.
- **Adaptive UI**: Dark/Light mode synchronization with the web content (on iOS).
- **Location Delegation**: (Android) Native location permission handling.

## Platform Details

### iOS (`ios/src`)

- **Tech Stack**: Swift, WKWebView.
- **Configuration**: Managed in `Settings.swift`.
- **Dependencies**: Managed via CocoaPods (`Podfile`).
- **Key Features**: 
  - `WKAppBoundDomains` for secure authentication.
  - Adaptive status bar and theme styling.

### Android (`android/source`)

- **Tech Stack**: Java/Kotlin, Android Browser Helper (TWA).
- **Configuration**: Managed in `app/build.gradle` (TWA manifest) and `LauncherActivity.java`.
- **Build System**: Gradle.
- **Key Features**:
  - Full-screen TWA experience.
  - Web Manifest integration.

## Getting Started

### Prerequisites

- **iOS**: macOS with Xcode and CocoaPods installed.
- **Android**: Android Studio with the latest Android SDK.

### Build Instructions

#### iOS
1. Navigate to `ios/src`.
2. Run `pod install`.
3. Open `Prajaakeeya.xcworkspace` in Xcode.
4. Build and run on a simulator or device.

#### Android
1. Navigate to `android/source`.
2. Open the project in Android Studio.
3. Sync Gradle and run the `app` module.

## License

This project is licensed under the Apache License 2.0 (as indicated in the source headers).
