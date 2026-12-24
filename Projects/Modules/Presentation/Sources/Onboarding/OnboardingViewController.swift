import Combine
import DesignSystem
import UIKit

public final class OnboardingViewController: UIViewController {

    public var onConfirm: (() -> Void)?

    private let viewModel: OnboardingViewModel
    private var cancellables = Set<AnyCancellable>()

    private let logoContainerView: UIView = {
        let view = UIView()
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }()

    private let symbolImageView: UIImageView = {
        let imageView = UIImageView(image: UIImage.Logo.symbol)
        imageView.contentMode = .scaleAspectFit
        imageView.alpha = 0.17
        imageView.translatesAutoresizingMaskIntoConstraints = false
        return imageView
    }()

    private let titleLabel: UILabel = {
        let label = UILabel()
        label.text = "Gongsamo"
        label.font = .gongsamoFont(.bold, size: 53)
        label.textColor = UIColor.Brand.primary
        label.textAlignment = .center
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()

    private let welcomeStackView: UIStackView = {
        let subtitleLabel = UILabel()
        subtitleLabel.text = "공차를 사랑하는 사람들의 모임,"
        subtitleLabel.font = .gongsamoFont(.medium, size: 18)

        let welcomeLabel = UILabel()
        welcomeLabel.text = "공사모에 오신 것을 환영합니다!"
        welcomeLabel.font = .gongsamoFont(.medium, size: 24)

        [subtitleLabel, welcomeLabel].forEach {
            $0.textColor = UIColor.Brand.primary
            $0.textAlignment = .center
        }

        let stackView = UIStackView(arrangedSubviews: [subtitleLabel, welcomeLabel])
        stackView.axis = .vertical
        stackView.alignment = .center
        stackView.spacing = 9
        stackView.translatesAutoresizingMaskIntoConstraints = false
        return stackView
    }()

    private let noticeContainerView: UIView = {
        let view = UIView()
        view.alpha = 0
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }()

    private let noticeGlowView = GlowView(
        size: CGSize(width: 206, height: 150),
        cornerRadius: 70,
        color: UIColor.Background.noticeGlow,
        blurRadius: 20
    )

    private let noticeLabel: UILabel = {
        let label = UILabel()
        label.numberOfLines = 0
        label.attributedText = OnboardingViewController.makeNoticeText()
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()

    private let confirmButton: GongsamoButton = {
        let button = GongsamoButton(title: "확인")
        button.alpha = 0
        button.isUserInteractionEnabled = false
        button.translatesAutoresizingMaskIntoConstraints = false
        return button
    }()

    public init(viewModel: OnboardingViewModel = OnboardingViewModel()) {
        self.viewModel = viewModel
        super.init(nibName: nil, bundle: nil)
    }

    @available(*, unavailable)
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    public override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = UIColor.Background.background
        setUpViews()
        setUpLayout()
        bind()
        confirmButton.addTarget(self, action: #selector(confirmButtonTapped), for: .touchUpInside)
    }

    public override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        viewModel.start()
    }

    private func setUpViews() {
        view.addSubview(logoContainerView)
        logoContainerView.addSubview(symbolImageView)
        logoContainerView.addSubview(titleLabel)

        view.addSubview(welcomeStackView)

        view.addSubview(noticeContainerView)
        noticeGlowView.translatesAutoresizingMaskIntoConstraints = false
        noticeContainerView.addSubview(noticeGlowView)
        noticeContainerView.addSubview(noticeLabel)

        view.addSubview(confirmButton)
    }

    private func setUpLayout() {
        let safeArea = view.safeAreaLayoutGuide
        let glowPadding = noticeGlowView.contentPadding

        NSLayoutConstraint.activate([
            logoContainerView.topAnchor.constraint(equalTo: safeArea.topAnchor, constant: 65),
            logoContainerView.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            logoContainerView.widthAnchor.constraint(equalToConstant: 277),
            logoContainerView.heightAnchor.constraint(equalToConstant: 184),

            symbolImageView.topAnchor.constraint(equalTo: logoContainerView.topAnchor),
            symbolImageView.centerXAnchor.constraint(equalTo: logoContainerView.centerXAnchor),
            symbolImageView.widthAnchor.constraint(equalToConstant: 184),
            symbolImageView.heightAnchor.constraint(equalToConstant: 184),

            titleLabel.centerXAnchor.constraint(equalTo: logoContainerView.centerXAnchor),
            titleLabel.centerYAnchor.constraint(equalTo: logoContainerView.centerYAnchor),
            titleLabel.heightAnchor.constraint(equalToConstant: 80),

            welcomeStackView.topAnchor.constraint(equalTo: safeArea.topAnchor, constant: 306),
            welcomeStackView.centerXAnchor.constraint(equalTo: view.centerXAnchor),

            noticeContainerView.topAnchor.constraint(equalTo: safeArea.topAnchor, constant: 418),
            noticeContainerView.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            noticeContainerView.widthAnchor.constraint(equalToConstant: 292),
            noticeContainerView.heightAnchor.constraint(equalToConstant: 150),

            noticeGlowView.centerXAnchor.constraint(equalTo: noticeContainerView.centerXAnchor),
            noticeGlowView.centerYAnchor.constraint(equalTo: noticeContainerView.centerYAnchor),
            noticeGlowView.widthAnchor.constraint(equalToConstant: 206 + glowPadding * 2),
            noticeGlowView.heightAnchor.constraint(equalToConstant: 150 + glowPadding * 2),

            noticeLabel.topAnchor.constraint(equalTo: noticeContainerView.topAnchor, constant: 25),
            noticeLabel.centerXAnchor.constraint(equalTo: noticeContainerView.centerXAnchor),

            confirmButton.leadingAnchor.constraint(equalTo: safeArea.leadingAnchor, constant: 27),
            confirmButton.trailingAnchor.constraint(equalTo: safeArea.trailingAnchor, constant: -27),
            confirmButton.bottomAnchor.constraint(equalTo: safeArea.bottomAnchor, constant: -37)
        ])
    }

    private func bind() {
        viewModel.$phase
            .receive(on: DispatchQueue.main)
            .sink { [weak self] phase in
                self?.render(phase)
            }
            .store(in: &cancellables)
    }

    private func render(_ phase: OnboardingViewModel.Phase) {
        switch phase {
        case .initial:
            break

        case .noticeVisible:
            UIView.animate(withDuration: 0.5) {
                self.noticeContainerView.alpha = 1
            }

        case .buttonVisible:
            confirmButton.isUserInteractionEnabled = true
            UIView.animate(withDuration: 0.5) {
                self.confirmButton.alpha = 1
            }
        }
    }

    @objc private func confirmButtonTapped() {
        onConfirm?()
    }

    private static func makeNoticeText() -> NSAttributedString {
        let text = """
        "본 애플리케이션(공사모)은
        공차(GongCha) 본사 및 공식 브랜드와
        아무런 관련이 없는 비공식 유저 커뮤니티입니다.
        공차 상표권은 해당 소유주에게 있습니다.”
        """

        let paragraphStyle = NSMutableParagraphStyle()
        paragraphStyle.alignment = .center
        paragraphStyle.minimumLineHeight = 25
        paragraphStyle.maximumLineHeight = 25

        let attributedText = NSMutableAttributedString(string: text, attributes: [
            .font: UIFont.gongsamoFont(.medium, size: 15),
            .foregroundColor: UIColor.Brand.primary,
            .paragraphStyle: paragraphStyle
        ])

        let unofficialRange = (text as NSString).range(of: "비공식")
        attributedText.addAttribute(.underlineStyle, value: NSUnderlineStyle.single.rawValue, range: unofficialRange)
        return attributedText
    }
}
