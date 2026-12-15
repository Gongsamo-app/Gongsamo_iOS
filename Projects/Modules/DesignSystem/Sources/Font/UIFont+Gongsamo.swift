import UIKit

public extension UIFont {
    static func gongsamoFont(_ weight: GongsamoFontWeight, size: CGFloat) -> UIFont {
        let font = weight.fontConvertible
        return UIFont(font: font, size: size) ?? .systemFont(ofSize: size, weight: weight.systemWeight)
    }
}

private extension GongsamoFontWeight {
    var fontConvertible: DesignSystemFontConvertible {
        let nixgon = DesignSystemFontFamily.NixgonfontsV20.self

        switch self {
        case .light:
            return nixgon.l

        case .medium:
            return nixgon.m

        case .bold:
            return nixgon.b
        }
    }

    var systemWeight: UIFont.Weight {
        switch self {
        case .light:
            return .light

        case .medium:
            return .medium

        case .bold:
            return .bold
        }
    }
}
