import UIKit

public final class GongsamoButton: UIButton {

    public static let height: CGFloat = 47

    public init(title: String) {
        super.init(frame: .zero)
        setTitle(title, for: .normal)
        configure()
    }

    @available(*, unavailable)
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    private func configure() {
        setTitleColor(UIColor.Background.background, for: .normal)
        titleLabel?.font = .gongsamoFont(.medium, size: 16)
        backgroundColor = UIColor.Brand.primary
        layer.cornerRadius = 8
        clipsToBounds = true
        heightAnchor.constraint(equalToConstant: Self.height).isActive = true
    }
}
