import DesignSystem
import UIKit

public final class SignUpViewController: UIViewController {

    public enum AccountIdValidation {
        case available
        case duplicated
    }

    public var onBack: (() -> Void)?
    public var onNext: (() -> Void)?
    public var onCheckAccountId: ((_ accountId: String) -> Void)?

    private let backButton: UIButton = {
        let button = UIButton(type: .custom)
        button.setImage(UIImage.Icon.back, for: .normal)
        button.translatesAutoresizingMaskIntoConstraints = false
        return button
    }()

    private let titleLabel: UILabel = {
        let label = UILabel()
        label.text = "회원가입"
        label.font = .gongsamoFont(.medium, size: 26)
        label.textColor = UIColor.Brand.primary
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()

    private let accountIdTextField: GongsamoTextField = {
        let textField = GongsamoTextField(placeholder: "아이디", actionTitle: "중복확인")
        textField.returnKeyType = .next
        textField.translatesAutoresizingMaskIntoConstraints = false
        return textField
    }()

    private let accountIdMessageLabel: UILabel = {
        let label = UILabel()
        label.font = .gongsamoFont(.medium, size: 12)
        label.isHidden = true
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()

    private let passwordTextField: GongsamoTextField = {
        let textField = GongsamoTextField(placeholder: "비밀번호", isPasswordField: true)
        textField.returnKeyType = .next
        textField.translatesAutoresizingMaskIntoConstraints = false
        return textField
    }()

    private let emailTextField: GongsamoTextField = {
        let textField = GongsamoTextField(placeholder: "이메일")
        textField.keyboardType = .emailAddress
        textField.returnKeyType = .done
        textField.translatesAutoresizingMaskIntoConstraints = false
        return textField
    }()

    private let emailMessageLabel: UILabel = {
        let label = UILabel()
        label.text = "유효하지 않은 형식이에요."
        label.font = .gongsamoFont(.medium, size: 12)
        label.textColor = UIColor.State.error
        label.isHidden = true
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()

    private let nextButton: GongsamoButton = {
        let button = GongsamoButton(title: "다음")
        button.translatesAutoresizingMaskIntoConstraints = false
        return button
    }()

    public override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = UIColor.Background.background
        setUpViews()
        setUpLayout()
        setUpActions()
    }

    public func showAccountIdValidation(_ validation: AccountIdValidation?) {
        switch validation {
        case .available:
            accountIdMessageLabel.text = "사용 가능한 아이디예요!"
            accountIdMessageLabel.textColor = UIColor.State.success
            accountIdMessageLabel.isHidden = false

        case .duplicated:
            accountIdMessageLabel.text = "이미 사용 중인 아이디예요!"
            accountIdMessageLabel.textColor = UIColor.State.error
            accountIdMessageLabel.isHidden = false

        case nil:
            accountIdMessageLabel.isHidden = true
        }
    }

    public func showEmailInvalidMessage(_ isVisible: Bool) {
        emailMessageLabel.isHidden = !isVisible
    }

    private func setUpViews() {
        [backButton, titleLabel, accountIdTextField, accountIdMessageLabel, passwordTextField, emailTextField, emailMessageLabel, nextButton]
            .forEach { view.addSubview($0) }

        [accountIdTextField, passwordTextField, emailTextField].forEach { $0.delegate = self }
    }

    private func setUpLayout() {
        let safeArea = view.safeAreaLayoutGuide

        NSLayoutConstraint.activate([
            backButton.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 8),
            backButton.topAnchor.constraint(equalTo: safeArea.topAnchor, constant: 16),
            backButton.widthAnchor.constraint(equalToConstant: 44),
            backButton.heightAnchor.constraint(equalToConstant: 44),

            titleLabel.topAnchor.constraint(equalTo: safeArea.topAnchor, constant: 25),
            titleLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor),

            accountIdTextField.topAnchor.constraint(equalTo: safeArea.topAnchor, constant: 125),
            accountIdTextField.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 38),
            accountIdTextField.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -45),

            accountIdMessageLabel.topAnchor.constraint(equalTo: safeArea.topAnchor, constant: 154),
            accountIdMessageLabel.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 44),

            passwordTextField.topAnchor.constraint(equalTo: safeArea.topAnchor, constant: 195),
            passwordTextField.leadingAnchor.constraint(equalTo: accountIdTextField.leadingAnchor),
            passwordTextField.trailingAnchor.constraint(equalTo: accountIdTextField.trailingAnchor),

            emailTextField.topAnchor.constraint(equalTo: safeArea.topAnchor, constant: 265),
            emailTextField.leadingAnchor.constraint(equalTo: accountIdTextField.leadingAnchor),
            emailTextField.trailingAnchor.constraint(equalTo: accountIdTextField.trailingAnchor),

            emailMessageLabel.topAnchor.constraint(equalTo: safeArea.topAnchor, constant: 294),
            emailMessageLabel.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 44),

            nextButton.topAnchor.constraint(equalTo: safeArea.topAnchor, constant: 355),
            nextButton.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 27),
            nextButton.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -27)
        ])
    }

    private func setUpActions() {
        backButton.addTarget(self, action: #selector(backButtonTapped), for: .touchUpInside)
        nextButton.addTarget(self, action: #selector(nextButtonTapped), for: .touchUpInside)
        accountIdTextField.actionButton?.addTarget(self, action: #selector(checkAccountIdButtonTapped), for: .touchUpInside)
        accountIdTextField.addTarget(self, action: #selector(accountIdChanged), for: .editingChanged)
        emailTextField.addTarget(self, action: #selector(emailChanged), for: .editingChanged)

        let tapGesture = UITapGestureRecognizer(target: self, action: #selector(dismissKeyboard))
        tapGesture.cancelsTouchesInView = false
        view.addGestureRecognizer(tapGesture)
    }

    @objc private func backButtonTapped() {
        onBack?()
    }

    @objc private func checkAccountIdButtonTapped() {
        let accountId = accountIdTextField.text ?? ""
        guard !accountId.isEmpty else { return }
        view.endEditing(true)
        onCheckAccountId?(accountId)
    }

    @objc private func accountIdChanged() {
        showAccountIdValidation(nil)
    }

    @objc private func emailChanged() {
        showEmailInvalidMessage(false)
    }

    @objc private func nextButtonTapped() {
        view.endEditing(true)
        guard Self.isValidEmail(emailTextField.text ?? "") else {
            showEmailInvalidMessage(true)
            return
        }
        onNext?()
    }

    @objc private func dismissKeyboard() {
        view.endEditing(true)
    }

    private static func isValidEmail(_ email: String) -> Bool {
        email.range(of: #"^[^@\s]+@[^@\s]+\.[^@\s]+$"#, options: .regularExpression) != nil
    }
}

extension SignUpViewController: UITextFieldDelegate {

    public func textFieldDidEndEditing(_ textField: UITextField) {
        guard textField === emailTextField else { return }
        let email = emailTextField.text ?? ""
        showEmailInvalidMessage(!email.isEmpty && !Self.isValidEmail(email))
    }

    public func textFieldShouldReturn(_ textField: UITextField) -> Bool {
        switch textField {
        case accountIdTextField:
            passwordTextField.becomeFirstResponder()

        case passwordTextField:
            emailTextField.becomeFirstResponder()

        default:
            textField.resignFirstResponder()
        }
        return true
    }
}
