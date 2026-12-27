import ProjectDescription

let project = Project(
    name: "Gongsamo_iOS",
    targets: [
        .target(
            name: "Gongsamo_iOS",
            destinations: [.iPhone, .iPad],
            product: .app,
            bundleId: "juhui.Gongsamo-iOS",
            deploymentTargets: .iOS("26.5"),
            infoPlist: .extendingDefault(with: [
                "UIApplicationSceneManifest": [
                    "UIApplicationSupportsMultipleScenes": false,
                    "UISceneConfigurations": [
                        "UIWindowSceneSessionRoleApplication": [
                            [
                                "UISceneConfigurationName": "Default Configuration",
                                "UISceneDelegateClassName": "$(PRODUCT_MODULE_NAME).SceneDelegate"
                            ]
                        ]
                    ]
                ],
                "UILaunchScreen": [:]
            ]),
            sources: ["Sources/**"],
            resources: ["Resources/**"],
            dependencies: [
                .project(target: "DesignSystem", path: "../Modules/DesignSystem"),
                .project(target: "Presentation", path: "../Modules/Presentation")
            ]
        )
    ]
)
