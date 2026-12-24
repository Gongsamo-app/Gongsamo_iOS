import ProjectDescription

let project = Project(
    name: "Presentation",
    targets: [
        .target(
            name: "Presentation",
            destinations: [.iPhone, .iPad],
            product: .framework,
            bundleId: "juhui.Gongsamo-iOS.Presentation",
            deploymentTargets: .iOS("26.5"),
            sources: ["Sources/**"],
            dependencies: [
                .project(target: "DesignSystem", path: "../DesignSystem")
            ]
        )
    ]
)
