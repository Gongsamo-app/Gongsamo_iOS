import DesignSystem
import UIKit

public final class SignUpProfileViewController: UIViewController {

    public enum NicknameValidation {
        case available
        case duplicated
        case unavailable
    }

    public var onBack: (() -> Void)?
    public var onConfirm: (() -> Void)?
    public var onCheckNickname: ((_ nickname: String) -> Void)?
    public var onShowLocationTerms: (() -> Void)?

    public var isMarketingAgreed: Bool { marketingCheckBox.isSelected }
    public var isLocationAgreed: Bool { locationCheckBox.isSelected }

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

    private let nicknameTextField: GongsamoTextField = {
        let textField = GongsamoTextField(placeholder: "닉네임 (최대 N글자 · 변경 불가)", actionTitle: "중복확인")
        textField.returnKeyType = .done
        textField.translatesAutoresizingMaskIntoConstraints = false
        return textField
    }()

    private let nicknameMessageLabel: UILabel = {
        let label = UILabel()
        label.font = .gongsamoFont(.medium, size: 12)
        label.isHidden = true
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()

    private let agreeAllCheckBox: GongsamoCheckBox = {
        let checkBox = GongsamoCheckBox(title: "전체 동의")
        checkBox.translatesAutoresizingMaskIntoConstraints = false
        return checkBox
    }()

    private let marketingCheckBox: GongsamoCheckBox = {
        let checkBox = GongsamoCheckBox(title: "마케팅 정보 수신 동의 (선택)")
        checkBox.translatesAutoresizingMaskIntoConstraints = false
        return checkBox
    }()

    private let locationCheckBox: GongsamoCheckBox = {
        let checkBox = GongsamoCheckBox(title: "위치정보 이용 동의 (선택)")
        checkBox.translatesAutoresizingMaskIntoConstraints = false
        return checkBox
    }()

    private let locationTermsButton: UIButton = {
        let button = UIButton(type: .system)
        button.setAttributedTitle(NSAttributedString(string: "상세보기 >", attributes: [
            .font: UIFont.gongsamoFont(.medium, size: 10),
            .foregroundColor: UIColor.Brand.secondary
        ]), for: .normal)
        button.translatesAutoresizingMaskIntoConstraints = false
        return button
    }()

    private let confirmButton: GongsamoButton = {
        let button = GongsamoButton(title: "확인")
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

    public func showNicknameValidation(_ validation: NicknameValidation?) {
        switch validation {
        case .available:
            nicknameMessageLabel.text = "사용 가능한 닉네임이에요!"
            nicknameMessageLabel.textColor = UIColor.State.success
            nicknameMessageLabel.isHidden = false

        case .duplicated:
            nicknameMessageLabel.text = "이미 사용 중인 닉네임이에요!"
            nicknameMessageLabel.textColor = UIColor.State.error
            nicknameMessageLabel.isHidden = false

        case .unavailable:
            nicknameMessageLabel.text = "사용할 수 없는 닉네임이에요."
            nicknameMessageLabel.textColor = UIColor.State.error
            nicknameMessageLabel.isHidden = false

        case nil:
            nicknameMessageLabel.isHidden = true
        }
    }

    private func setUpViews() {
        [
            backButton, titleLabel, nicknameTextField, nicknameMessageLabel,
            agreeAllCheckBox, marketingCheckBox, locationCheckBox, locationTermsButton, confirmButton
        ].forEach { view.addSubview($0) }

        nicknameTextField.delegate = self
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

            nicknameTextField.topAnchor.constraint(equalTo: safeArea.topAnchor, constant: 125),
            nicknameTextField.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 38),
            nicknameTextField.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -45),

            nicknameMessageLabel.topAnchor.constraint(equalTo: safeArea.topAnchor, constant: 154),
            nicknameMessageLabel.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 44),

            agreeAllCheckBox.topAnchor.constraint(equalTo: safeArea.topAnchor, constant: 222),
            agreeAllCheckBox.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 36),
            agreeAllCheckBox.heightAnchor.constraint(equalToConstant: 24),

            marketingCheckBox.topAnchor.constraint(equalTo: safeArea.topAnchor, constant: 263),
            marketingCheckBox.leadingAnchor.constraint(equalTo: agreeAllCheckBox.leadingAnchor),
            marketingCheckBox.heightAnchor.constraint(equalToConstant: 24),

            locationCheckBox.topAnchor.constraint(equalTo: safeArea.topAnchor, constant: 296),
            locationCheckBox.leadingAnchor.constraint(equalTo: agreeAllCheckBox.leadingAnchor),
            locationCheckBox.heightAnchor.constraint(equalToConstant: 24),

            locationTermsButton.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 233),
            locationTermsButton.centerYAnchor.constraint(equalTo: locationCheckBox.centerYAnchor),

            confirmButton.topAnchor.constraint(equalTo: safeArea.topAnchor, constant: 355),
            confirmButton.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 27),
            confirmButton.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -27)
        ])
    }

    private func setUpActions() {
        backButton.addTarget(self, action: #selector(backButtonTapped), for: .touchUpInside)
        confirmButton.addTarget(self, action: #selector(confirmButtonTapped), for: .touchUpInside)
        locationTermsButton.addTarget(self, action: #selector(locationTermsButtonTapped), for: .touchUpInside)
        nicknameTextField.actionButton?.addTarget(self, action: #selector(checkNicknameButtonTapped), for: .touchUpInside)
        nicknameTextField.addTarget(self, action: #selector(nicknameChanged), for: .editingChanged)

        agreeAllCheckBox.addTarget(self, action: #selector(agreeAllChanged), for: .valueChanged)
        marketingCheckBox.addTarget(self, action: #selector(optionalAgreementChanged), for: .valueChanged)
        locationCheckBox.addTarget(self, action: #selector(optionalAgreementChanged), for: .valueChanged)

        let tapGesture = UITapGestureRecognizer(target: self, action: #selector(dismissKeyboard))
        tapGesture.cancelsTouchesInView = false
        view.addGestureRecognizer(tapGesture)
    }

    @objc private func backButtonTapped() {
        onBack?()
    }

    @objc private func confirmButtonTapped() {
        view.endEditing(true)
        onConfirm?()
    }

    @objc private func locationTermsButtonTapped() {
        onShowLocationTerms?()
    }

    @objc private func checkNicknameButtonTapped() {
        let nickname = nicknameTextField.text ?? ""
        guard !nickname.isEmpty else { return }
        view.endEditing(true)
        onCheckNickname?(nickname)
    }

    @objc private func nicknameChanged() {
        showNicknameValidation(nil)
    }

    @objc private func agreeAllChanged() {
        let isSelected = agreeAllCheckBox.isSelected
        marketingCheckBox.isSelected = isSelected
        locationCheckBox.isSelected = isSelected
    }

    @objc private func optionalAgreementChanged() {
        agreeAllCheckBox.isSelected = marketingCheckBox.isSelected && locationCheckBox.isSelected
    }

    @objc private func dismissKeyboard() {
        view.endEditing(true)
    }
}

extension SignUpProfileViewController: UITextFieldDelegate {

    public func textFieldShouldReturn(_ textField: UITextField) -> Bool {
        textField.resignFirstResponder()
        return true
    }
}
