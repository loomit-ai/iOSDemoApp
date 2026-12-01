// swift-tools-version:5.9
import PackageDescription

// Dependencies of the demo app.
//
// The `demo-app` Xcode target links the `DemoAppDependencies` product of this local
// package, and so gets every product listed below. The list follows the format provided
// in our integration documentation: https://docs.loomit.x3mads.com/docs/sdk/ios/#choose-mediators-and-networks
//
// Versions are exact: each adapter is built against one specific network SDK version.
// When you bump a network, bump its SDK, its XMediator adapter and its AppLovin MAX and
// LevelPlay mediation adapters together.

let package = Package(
    name: "DemoAppDependencies",
    platforms: [.iOS(.v16)],
    products: [
        .library(name: "DemoAppDependencies", targets: ["DemoAppDependencies"]),
    ],
    dependencies: [
        // -- XMediator --
        .package(url: "https://github.com/x3mads/xmediator-swift-package.git", exact: "1.182.0"),

        // -- Mediation libraries --
        // AppLovin MAX
        .package(url: "https://github.com/AppLovin/AppLovin-MAX-Swift-Package.git", exact: "13.7.0"),
        .package(url: "https://github.com/x3mads/xmediator-applovin-swift-package.git", exact: "13.7.1"),
        // LevelPlay (IronSource)
        .package(url: "https://github.com/ironsource-mobile/LevelPlay-Swift-Package.git", exact: "9.8.0"),
        .package(url: "https://github.com/x3mads/xmediator-ironsource-swift-package.git", exact: "9.8.0"),
        // Google Ads
        .package(url: "https://github.com/googleads/swift-package-manager-google-mobile-ads.git", exact: "13.13.0"),
        .package(url: "https://github.com/x3mads/xmediator-googleads-swift-package.git", exact: "13.13.0"),
        // Google UMP (consent)
        .package(url: "https://github.com/googleads/swift-package-manager-google-user-messaging-platform.git", exact: "3.1.0"),
        .package(url: "https://github.com/x3mads/xmediator-google-ump-swift-package.git", exact: "3.1.1"),

        // -- Ad networks --
        // AppLovin
        .package(url: "https://github.com/x3mads/xmediator-levelplay-applovin-swift-package.git", exact: "5.10.0"),
        // Chartboost
        .package(url: "https://github.com/ChartBoost/chartboost-monetization-ios-sdk.git", exact: "9.14.2"),
        .package(url: "https://github.com/x3mads/xmediator-chartboost-swift-package.git", exact: "9.14.200"),
        .package(url: "https://github.com/AppLovin/AppLovin-MAX-Swift-Package-Chartboost.git", exact: "9140200.0.0"),
        .package(url: "https://github.com/x3mads/xmediator-levelplay-chartboost-swift-package.git", exact: "5.10.0"),
        // DT Exchange
        .package(url: "https://github.com/inner-active/DTExchangeSDK-iOS-SPM.git", exact: "8.4.10"),
        .package(url: "https://github.com/x3mads/xmediator-fyber-swift-package.git", exact: "8.4.1000"),
        .package(url: "https://github.com/AppLovin/AppLovin-MAX-Swift-Package-Fyber.git", exact: "8041001.0.0"),
        .package(url: "https://github.com/ironsource-mobile/LevelPlay-Fyber-Adapter-Swift-Package.git", exact: "5.12.0"),
        // Google Ads
        .package(url: "https://github.com/AppLovin/AppLovin-MAX-Swift-Package-GoogleAdsManager.git", exact: "13130000.0.0"),
        .package(url: "https://github.com/AppLovin/AppLovin-MAX-Swift-Package-Google.git", exact: "13130000.0.0"),
        .package(url: "https://github.com/ironsource-mobile/LevelPlay-AdMob-Adapter-Swift-Package.git", exact: "5.20.0"),
        // IronSource
        .package(url: "https://github.com/x3mads/xmediator-applovin-max-ironsource-swift-package.git", exact: "908000000.0.0"),
        // Unity Ads
        .package(url: "https://github.com/Unity-Technologies/Unity-Ads-Swift-Package.git", exact: "4.22.0"),
        .package(url: "https://github.com/x3mads/xmediator-unity-ads-swift-package.git", exact: "4.22.0"),
        .package(url: "https://github.com/AppLovin/AppLovin-MAX-Swift-Package-UnityAds.git", exact: "4220000.0.0"),
        .package(url: "https://github.com/ironsource-mobile/LevelPlay-UnityAds-Adapter-Swift-Package.git", exact: "5.14.0"),
        // Liftoff Monetize
        .package(url: "https://github.com/Vungle/VungleAdsSDK-SwiftPackageManager.git", exact: "7.8.0"),
        .package(url: "https://github.com/x3mads/xmediator-vungle-swift-package.git", exact: "7.8.0"),
        .package(url: "https://github.com/AppLovin/AppLovin-MAX-Swift-Package-Liftoff.git", exact: "7080000.0.0"),
        .package(url: "https://github.com/ironsource-mobile/LevelPlay-Vungle-Adapter-Swift-Package.git", exact: "5.17.0"),
    ],
    targets: [
        .target(
            name: "DemoAppDependencies",
            dependencies: [
                // -- XMediator --
                .product(name: "XMediator", package: "xmediator-swift-package"),

                // -- Mediation libraries --
                .product(name: "AppLovinSDK", package: "applovin-max-swift-package"),
                .product(name: "XMediatorAppLovin", package: "xmediator-applovin-swift-package"),
                .product(name: "UnityMediationSDK", package: "levelplay-swift-package"),
                .product(name: "XMediatorIronSource", package: "xmediator-ironsource-swift-package"),
                .product(name: "GoogleMobileAds", package: "swift-package-manager-google-mobile-ads"),
                .product(name: "XMediatorGoogleAds", package: "xmediator-googleads-swift-package"),
                .product(name: "GoogleUserMessagingPlatform", package: "swift-package-manager-google-user-messaging-platform"),
                .product(name: "XMediatorGoogleUMP", package: "xmediator-google-ump-swift-package"),

                // -- Ad networks --
                // AppLovin
                .product(name: "LevelPlayAppLovinAdapter", package: "xmediator-levelplay-applovin-swift-package"),
                // Chartboost
                .product(name: "ChartboostSDK", package: "chartboost-monetization-ios-sdk"),
                .product(name: "XMediatorChartboost", package: "xmediator-chartboost-swift-package"),
                .product(name: "AppLovinMediationChartboostAdapter", package: "applovin-max-swift-package-chartboost"),
                .product(name: "LevelPlayChartboostAdapter", package: "xmediator-levelplay-chartboost-swift-package"),
                // DT Exchange
                .product(name: "DTExchangeSDK", package: "dtexchangesdk-ios-spm"),
                .product(name: "XMediatorFyber", package: "xmediator-fyber-swift-package"),
                .product(name: "AppLovinMediationFyberAdapter", package: "applovin-max-swift-package-fyber"),
                .product(name: "FyberAdapter", package: "levelplay-fyber-adapter-swift-package"),
                // Google Ads
                .product(name: "AppLovinMediationGoogleAdManagerAdapter", package: "applovin-max-swift-package-googleadsmanager"),
                .product(name: "AppLovinMediationGoogleAdapter", package: "applovin-max-swift-package-google"),
                .product(name: "AdMobAdapter", package: "levelplay-admob-adapter-swift-package"),
                // IronSource
                .product(name: "AppLovinMediationIronSourceAdapter", package: "xmediator-applovin-max-ironsource-swift-package"),
                // Unity Ads
                .product(name: "UnityAds", package: "unity-ads-swift-package"),
                .product(name: "XMediatorUnityAds", package: "xmediator-unity-ads-swift-package"),
                .product(name: "AppLovinMediationUnityAdsAdapter", package: "applovin-max-swift-package-unityads"),
                .product(name: "UnityAdsAdapter", package: "levelplay-unityads-adapter-swift-package"),
                // Liftoff Monetize
                .product(name: "VungleAdsSDK", package: "vungleadssdk-swiftpackagemanager"),
                .product(name: "XMediatorVungle", package: "xmediator-vungle-swift-package"),
                .product(name: "AppLovinMediationVungleAdapter", package: "applovin-max-swift-package-liftoff"),
                .product(name: "VungleAdapter", package: "levelplay-vungle-adapter-swift-package"),
            ]
        ),
    ]
)
