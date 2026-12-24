import UIKit

public final class GongsamoTextField: UITextField {

    private static let height: CGFloat = 24
    private static let leftInset: CGFloat = 6
    private static let eyeSize: CGFloat = 22
    private static let eyeTrailingInset: CGFloat = 5

    private let isPasswordField: Bool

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

    public init(placeholder: String, isPasswordField: Bool = false) {
        self.isPasswordField = isPasswordField
        super.init(frame: .zero)
        configure(placeholder: placeholder)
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

    @objc private func eyeButtonTapped() {
        let text = self.text
        isSecureTextEntry.toggle()
        self.text = nil
        self.text = text
        eyeButton.setImage(isSecureTextEntry ? UIImage.Icon.eyeSlashed : UIImage.Icon.eyeOpen, for: .normal)
    }
}
