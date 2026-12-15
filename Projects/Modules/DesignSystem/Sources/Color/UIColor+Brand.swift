import UIKit

public extension UIColor {
    struct Brand {}
}

public extension UIColor.Brand {
    static let primary: UIColor = DesignSystemAsset.Brand.primary.color
    static let secondary: UIColor = DesignSystemAsset.Brand.secondary.color
    static let secondaryLight: UIColor = DesignSystemAsset.Brand.secondaryLight.color
}
