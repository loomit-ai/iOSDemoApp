# X3M Library Implementation Example Demo

This project serves as an example of how to implement the X3M library to display advertisements in your application.

## Overview

This project demonstrates the integration of the X3M library, showcasing how to effectively implement and display ads using its features and functionalities.

## Features

- Example implementation of X3M library
- Demonstration of ad display capabilities

## Getting Started

### Prerequisites

- Xcode 16 or later.
- The app targets iOS 16.6 or later.

For basic use and demonstration purposes, there are no other prerequisites. This project is designed to showcase the implementation of the X3M library without requiring additional setup.

However, to test with production ads:

- You will need an X3M account. If you don't have one, you can sign up at [X3M's official website](https://www.x3mads.com).
- Familiarity with the X3M platform and its configuration process is recommended.

### Installation

Dependencies are managed with [Swift Package Manager](https://www.swift.org/documentation/package-manager/).

1. Clone or download the [repository](https://github.com/x3mads/iOSDemoApp.git).
2. Open `demo-app.xcodeproj` in Xcode.
   - Xcode resolves and downloads the Swift packages automatically the first time. This can take a few minutes, since the ad network SDKs are large.
   - If it doesn't, use **File > Packages > Resolve Package Versions**.
3. Select the `demo-app` scheme and run the project.

## Dependencies

All dependencies are declared in [`Dependencies/Package.swift`](Dependencies/Package.swift), a local Swift package that follows the same format as the one provided in our [integration documentation](https://docs.loomit.x3mads.com/docs/sdk/ios/#choose-mediators-and-networks). The `demo-app` target links its single product, `DemoAppDependencies`, and gets every SDK and adapter through it. The app code imports the modules directly (for example `import XMediator`).

The resolved versions are recorded in `demo-app.xcodeproj/project.xcworkspace/xcshareddata/swiftpm/Package.resolved`.

### What's included

- **XMediator** core.
- **Mediators**: AppLovin MAX, LevelPlay (IronSource) and Google Ads, each with its SDK and its XMediator adapter, plus Google UMP for consent.
- **Networks**: AppLovin, Chartboost, DT Exchange, Google Ads, IronSource, Unity Ads and Liftoff Monetize. For each one: its SDK, its XMediator adapter (when there is one), and the adapters that let AppLovin MAX and LevelPlay mediate it.

Three mediation adapters are provided through X3M packages (`xmediator-levelplay-applovin-swift-package`, `xmediator-levelplay-chartboost-swift-package` and `xmediator-applovin-max-ironsource-swift-package`). They ship the same adapters as the official packages, packaged so they can be combined with the rest of the dependencies without Swift Package Manager conflicts.

### Linker flags

The target sets `OTHER_LDFLAGS = -ObjC`, which several ad network SDKs require. Add it to your own app's target too.

### Updating versions

Every package is pinned with `exact:`, because each adapter is built against one specific network SDK version. To update:

1. Edit the versions in `Dependencies/Package.swift`. When you update a network, update its SDK, its XMediator adapter and its AppLovin MAX and LevelPlay adapters together. Our [integration documentation](https://docs.loomit.x3mads.com/docs/sdk/ios/#choose-mediators-and-networks) provides a compatible set of versions.
2. In Xcode, run **File > Packages > Resolve Package Versions**.

If resolution fails, the versions usually don't target the same network SDK version.

To try a new XMediator release, update `xmediator-swift-package` and the adapters released with it in `Package.swift`, then run the app.

## Legacy CocoaPods setup

The [`Cocoapods`](Cocoapods) folder contains a CocoaPods version of the project, for integrations that use CocoaPods. It builds the same app from the same sources (`demo-app/`); only the way dependencies are installed changes. The Swift Package Manager project is the recommended setup.

1. Install [CocoaPods](https://guides.cocoapods.org/using/getting-started.html).
2. In the terminal, go to the `Cocoapods` folder and run `pod install`.
3. Open `Cocoapods/demo-app.xcworkspace` (not the `.xcodeproj`) in Xcode.
4. Select the `demo-app` scheme and run the project.

Dependencies are listed in [`Cocoapods/Podfile`](Cocoapods/Podfile) without fixed versions, so `pod install` installs the latest ones. Both Xcode projects share the app sources, so a source file added to or removed from the app must be updated in both.

## Usage

For detailed information on how to use this X3M library implementation, please refer to the official X3M Ads documentation:

[X3M Ads Documentation](https://docs.loomit.x3mads.com/docs/sdk/ios/)

This documentation provides comprehensive guides and examples for integrating and utilizing the X3M library in your projects.

## Contributing

Contributions are welcome! Please feel free to submit a Pull Request.

## License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## Acknowledgements

- X3M Library
