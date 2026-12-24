import DesignSystem
import UIKit

public final class LoginViewController: UIViewController {

    public var onLogin: ((_ accountId: String, _ password: String) -> Void)?
    public var onSignUp: (() -> Void)?

    private let symbolImageView: UIImageView = {
        let imageView = UIImageView(image: UIImage.Logo.symbol)
        imageView.contentMode = .scaleAspectFit
        imageView.alpha = 0.11
        imageView.translatesAutoresizingMaskIntoConstraints = false
        return imageView
    }()

    private let titleLabel: UILabel = {
        let label = UILabel()
        label.text = "오늘의 꿀조합을 찾아볼까요?"
        label.font = .gongsamoFont(.medium, size: 26)
        label.textColor = UIColor.Brand.primary
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()

    private let subtitleLabel: UILabel = {
        let label = UILabel()
        label.text = "로그인하고 취향에 맞는 조합을 발견해 보세요."
        label.font = .gongsamoFont(.medium, size: 15)
        label.textColor = UIColor.Brand.secondary
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()

    private let accountIdTextField: GongsamoTextField = {
        let textField = GongsamoTextField(placeholder: "아이디")
        textField.returnKeyType = .next
        textField.translatesAutoresizingMaskIntoConstraints = false
        return textField
    }()

    private let passwordTextField: GongsamoTextField = {
        let textField = GongsamoTextField(placeholder: "비밀번호", isPasswordField: true)
        textField.returnKeyType = .done
        textField.translatesAutoresizingMaskIntoConstraints = false
        return textField
    }()

    private let loginButton: GongsamoButton = {
        let button = GongsamoButton(title: "로그인")
        button.translatesAutoresizingMaskIntoConstraints = false
        return button
    }()

    private let signUpPromptLabel: UILabel = {
        let label = UILabel()
        label.text = "계정이 없으신가요?"
        label.font = .gongsamoFont(.medium, size: 15)
        label.textColor = UIColor.Brand.secondary
        return label
    }()

    private let signUpButton: UIButton = {
        let button = UIButton(type: .system)
        let title = NSAttributedString(string: "회원가입", attributes: [
            .font: UIFont.gongsamoFont(.medium, size: 15),
            .foregroundColor: UIColor.Brand.primary,
            .underlineStyle: NSUnderlineStyle.single.rawValue
        ])
        button.setAttributedTitle(title, for: .normal)
        return button
    }()

    private lazy var signUpStackView: UIStackView = {
        let stackView = UIStackView(arrangedSubviews: [signUpPromptLabel, signUpButton])
        stackView.axis = .horizontal
        stackView.spacing = 6
        stackView.translatesAutoresizingMaskIntoConstraints = false
        return stackView
    }()

    public override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = UIColor.Background.background
        setUpViews()
        setUpLayout()
        setUpActions()
    }

    private func setUpViews() {
        [symbolImageView, titleLabel, subtitleLabel, accountIdTextField, passwordTextField, loginButton, signUpStackView]
            .forEach { view.addSubview($0) }

        accountIdTextField.delegate = self
        passwordTextField.delegate = self
    }

    private func setUpLayout() {
        let safeArea = view.safeAreaLayoutGuide

        NSLayoutConstraint.activate([
            symbolImageView.topAnchor.constraint(equalTo: safeArea.topAnchor, constant: 58),
            symbolImageView.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -4),
            symbolImageView.widthAnchor.constraint(equalToConstant: 118),
            symbolImageView.heightAnchor.constraint(equalToConstant: 118),

            titleLabel.topAnchor.constraint(equalTo: safeArea.topAnchor, constant: 117),
            titleLabel.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 18),

            subtitleLabel.topAnchor.constraint(equalTo: titleLabel.topAnchor, constant: 35),
            subtitleLabel.leadingAnchor.constraint(equalTo: titleLabel.leadingAnchor),

            accountIdTextField.topAnchor.constraint(equalTo: safeArea.topAnchor, constant: 216),
            accountIdTextField.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 38),
            accountIdTextField.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -45),

            passwordTextField.topAnchor.constraint(equalTo: safeArea.topAnchor, constant: 269),
            passwordTextField.leadingAnchor.constraint(equalTo: accountIdTextField.leadingAnchor),
            passwordTextField.trailingAnchor.constraint(equalTo: accountIdTextField.trailingAnchor),

            loginButton.topAnchor.constraint(equalTo: safeArea.topAnchor, constant: 355),
            loginButton.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 27),
            loginButton.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -27),

            signUpStackView.topAnchor.constraint(equalTo: safeArea.topAnchor, constant: 415),
            signUpStackView.centerXAnchor.constraint(equalTo: view.centerXAnchor)
        ])
    }

    private func setUpActions() {
        loginButton.addTarget(self, action: #selector(loginButtonTapped), for: .touchUpInside)
        signUpButton.addTarget(self, action: #selector(signUpButtonTapped), for: .touchUpInside)

        let tapGesture = UITapGestureRecognizer(target: self, action: #selector(dismissKeyboard))
        tapGesture.cancelsTouchesInView = false
        view.addGestureRecognizer(tapGesture)
    }

    @objc private func loginButtonTapped() {
        view.endEditing(true)
        onLogin?(accountIdTextField.text ?? "", passwordTextField.text ?? "")
    }

    @objc private func signUpButtonTapped() {
        onSignUp?()
    }

    @objc private func dismissKeyboard() {
        view.endEditing(true)
    }
}

extension LoginViewController: UITextFieldDelegate {

    public func textFieldShouldReturn(_ textField: UITextField) -> Bool {
        if textField === accountIdTextField {
            passwordTextField.becomeFirstResponder()
        } else {
            textField.resignFirstResponder()
        }
        return true
    }
}
