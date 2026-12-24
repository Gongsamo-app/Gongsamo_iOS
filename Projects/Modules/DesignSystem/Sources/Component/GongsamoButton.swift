import UIKit

public final class GongsamoButton: UIButton {

    public static let height: CGFloat = 47
    private static let highlightedAlpha: CGFloat = 0.7

    public init(title: String) {
        super.init(frame: .zero)
        setTitle(title, for: .normal)
        configure()
    }

    @available(*, unavailable)
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    public override var isHighlighted: Bool {
        didSet {
            UIView.animate(withDuration: 0.15, delay: 0, options: [.allowUserInteraction, .beginFromCurrentState]) {
                self.alpha = self.isHighlighted ? Self.highlightedAlpha : 1
            }
        }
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
