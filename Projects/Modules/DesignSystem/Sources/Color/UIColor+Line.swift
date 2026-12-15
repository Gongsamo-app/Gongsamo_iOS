import UIKit

public extension UIColor {
    struct Line {}
}

public extension UIColor.Line {
    static let border: UIColor = DesignSystemAsset.Line.border.color
    static let divider: UIColor = DesignSystemAsset.Line.divider.color
}
