import UIKit

public extension UIColor {
    struct Text {}
}

public extension UIColor.Text {
    static let textPrimary: UIColor = DesignSystemAsset.Text.textPrimary.color
    static let textSecondary: UIColor = DesignSystemAsset.Text.textSecondary.color
    static let textPlaceholder: UIColor = DesignSystemAsset.Text.textPlaceholder.color
}
