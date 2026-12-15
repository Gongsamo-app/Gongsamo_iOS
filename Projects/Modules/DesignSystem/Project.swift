import ProjectDescription

let project = Project(
    name: "DesignSystem",
    targets: [
        .target(
            name: "DesignSystem",
            destinations: [.iPhone, .iPad],
            product: .framework,
            bundleId: "juhui.Gongsamo-iOS.DesignSystem",
            deploymentTargets: .iOS("26.5"),
            sources: ["Sources/**"],
            resources: ["Resources/**"]
        )
    ]
)
