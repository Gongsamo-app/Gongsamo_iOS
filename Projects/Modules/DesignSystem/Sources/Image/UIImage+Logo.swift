import UIKit

public extension UIImage {
    struct Logo {}
}

public extension UIImage.Logo {
    static let wordmark: UIImage = DesignSystemAsset.Logo.wordmark.image
    static let symbol: UIImage = DesignSystemAsset.Logo.symbol.image
}
