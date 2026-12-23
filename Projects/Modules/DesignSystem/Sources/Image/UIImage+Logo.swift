import UIKit

public extension UIImage {
    struct Logo {}
    struct Onboarding {}
}

public extension UIImage.Logo {
    static let main: UIImage = DesignSystemAsset.Logo.main.image
    static let symbol: UIImage = DesignSystemAsset.Logo.symbol.image
}

public extension UIImage.Onboarding {
    static let logo: UIImage = DesignSystemAsset.Onboarding.logo.image
}
