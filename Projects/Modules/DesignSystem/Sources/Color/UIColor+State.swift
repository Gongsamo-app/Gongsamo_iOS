import UIKit

public extension UIColor {
    struct State {}
}

public extension UIColor.State {
    static let like: UIColor = DesignSystemAsset.State.like.color
    static let error: UIColor = DesignSystemAsset.State.error.color
    static let success: UIColor = DesignSystemAsset.State.success.color
}
