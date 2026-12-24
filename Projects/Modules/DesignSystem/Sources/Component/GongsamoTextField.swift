import UIKit

public final class GongsamoTextField: UITextField {

    private static let height: CGFloat = 24
    private static let leftInset: CGFloat = 6
    private static let eyeSize: CGFloat = 22
    private static let eyeTrailingInset: CGFloat = 5

    private static let actionButtonSize = CGSize(width: 61.333, height: 24)
    private static let actionButtonTrailingInset: CGFloat = 3

    private let isPasswordField: Bool

    public private(set) var actionButton: UIButton?

    private let underlineView: UIView = {
        let view = UIView()
        view.backgroundColor = UIColor.Brand.secondary
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }()

    private lazy var eyeButton: UIButton = {
        let button = UIButton(type: .custom)
        button.frame = CGRect(x: 0, y: 0, width: Self.eyeSize, height: Self.eyeSize)
        button.setImage(UIImage.Icon.eyeSlashed, for: .normal)
        button.addTarget(self, action: #selector(eyeButtonTapped), for: .touchUpInside)
        return button
    }()

    public init(placeholder: String, isPasswordField: Bool = false, actionTitle: String? = nil) {
        self.isPasswordField = isPasswordField
        super.init(frame: .zero)
        configure(placeholder: placeholder)
        if let actionTitle {
            setUpActionButton(title: actionTitle)
        }
    }

    @available(*, unavailable)
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    private func configure(placeholder: String) {
        font = .gongsamoFont(.medium, size: 15)
        textColor = UIColor.Text.textPrimary
        tintColor = UIColor.Brand.primary
        attributedPlaceholder = NSAttributedString(string: placeholder, attributes: [
            .font: UIFont.gongsamoFont(.light, size: 15),
            .foregroundColor: UIColor.Text.textPlaceholder
        ])
        autocapitalizationType = .none
        autocorrectionType = .no
        spellCheckingType = .no

        leftView = UIView(frame: CGRect(x: 0, y: 0, width: Self.leftInset, height: 1))
        leftViewMode = .always

        if isPasswordField {
            isSecureTextEntry = true
            let container = UIView(frame: CGRect(x: 0, y: 0, width: Self.eyeSize + Self.eyeTrailingInset, height: Self.eyeSize))
            container.addSubview(eyeButton)
            rightView = container
            rightViewMode = .always
        }

        addSubview(underlineView)
        NSLayoutConstraint.activate([
            underlineView.leadingAnchor.constraint(equalTo: leadingAnchor),
            underlineView.trailingAnchor.constraint(equalTo: trailingAnchor),
            underlineView.bottomAnchor.constraint(equalTo: bottomAnchor),
            underlineView.heightAnchor.constraint(equalToConstant: 1),
            heightAnchor.constraint(equalToConstant: Self.height)
        ])
    }

    private func setUpActionButton(title: String) {
        let size = Self.actionButtonSize
        let button = ActionButton(type: .custom)
        button.setTitle(title, for: .normal)
        button.frame = CGRect(origin: .zero, size: size)

        let container = UIView(frame: CGRect(
            x: 0,
            y: 0,
            width: size.width + Self.actionButtonTrailingInset,
            height: Self.height + 8
        ))
        container.addSubview(button)
        rightView = container
        rightViewMode = .always
        actionButton = button
    }

    @objc private func eyeButtonTapped() {
        let text = self.text
        isSecureTextEntry.toggle()
        self.text = nil
        self.text = text
        eyeButton.setImage(isSecureTextEntry ? UIImage.Icon.eyeSlashed : UIImage.Icon.eyeOpen, for: .normal)
    }
}

private final class ActionButton: UIButton {

    override init(frame: CGRect) {
        super.init(frame: frame)
        setTitleColor(UIColor.Background.background, for: .normal)
        titleLabel?.font = .gongsamoFont(.medium, size: 13.333)
        backgroundColor = UIColor.Brand.primary
        layer.cornerRadius = 4.203
        clipsToBounds = true
    }

    @available(*, unavailable)
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    override var isHighlighted: Bool {
        didSet {
            UIView.animate(withDuration: 0.15, delay: 0, options: [.allowUserInteraction, .beginFromCurrentState]) {
                self.alpha = self.isHighlighted ? 0.7 : 1
            }
        }
    }
}
