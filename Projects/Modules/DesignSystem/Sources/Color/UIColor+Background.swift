import UIKit

public extension UIColor {
    struct Background {}
}

public extension UIColor.Background {
    static let background: UIColor = DesignSystemAsset.Background.background.color
    static let surface: UIColor = DesignSystemAsset.Background.surface.color
    static let tabBar: UIColor = DesignSystemAsset.Background.tabBar.color
    static let selectedRow: UIColor = DesignSystemAsset.Background.selectedRow.color
    static let noticeGlow: UIColor = DesignSystemAsset.Background.noticeGlow.color
}
