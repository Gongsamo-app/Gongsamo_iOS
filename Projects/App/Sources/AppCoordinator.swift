import Presentation
import UIKit

final class AppCoordinator {

    private let window: UIWindow
    private let navigationController = UINavigationController()

    init(window: UIWindow) {
        self.window = window
        navigationController.setNavigationBarHidden(true, animated: false)
    }

    func start() {
        showOnboarding()
        window.makeKeyAndVisible()
    }

    private func showOnboarding() {
        let onboardingViewController = OnboardingViewController()
        onboardingViewController.onConfirm = { [weak self] in
            self?.showLogin()
        }
        window.rootViewController = onboardingViewController
    }

    private func showLogin() {
        let loginViewController = LoginViewController()
        loginViewController.onSignUp = { [weak self] in
            self?.showSignUp()
        }
        navigationController.setViewControllers([loginViewController], animated: false)
        UIView.transition(with: window, duration: 0.3, options: .transitionCrossDissolve) {
            self.window.rootViewController = self.navigationController
        }
    }

    private func showSignUp() {
        let signUpViewController = SignUpViewController()
        signUpViewController.onBack = { [weak self] in
            self?.navigationController.popViewController(animated: true)
        }
        signUpViewController.onCheckAccountId = { [weak signUpViewController] accountId in
            // 서버 연동 전 임시 동작. API 연동 시 중복 확인 요청으로 교체한다.
            let usedAccountIds = ["gongsamo", "admin"]
            let isDuplicated = usedAccountIds.contains(accountId.lowercased())
            signUpViewController?.showAccountIdValidation(isDuplicated ? .duplicated : .available)
        }
        signUpViewController.onNext = { [weak self] in
            self?.showSignUpProfile()
        }
        navigationController.pushViewController(signUpViewController, animated: true)
    }

    private func showSignUpProfile() {
        let profileViewController = SignUpProfileViewController()
        profileViewController.onBack = { [weak self] in
            self?.navigationController.popViewController(animated: true)
        }
        profileViewController.onCheckNickname = { [weak profileViewController] nickname in
            // 서버 연동 전 임시 동작. API 연동 시 닉네임 확인 요청으로 교체한다.
            let usedNicknames = ["공사모", "admin"]
            let unavailableNicknames = ["운영자", "관리자"]
            if usedNicknames.contains(nickname.lowercased()) {
                profileViewController?.showNicknameValidation(.duplicated)
            } else if unavailableNicknames.contains(nickname) {
                profileViewController?.showNicknameValidation(.unavailable)
            } else {
                profileViewController?.showNicknameValidation(.available)
            }
        }
        navigationController.pushViewController(profileViewController, animated: true)
    }
}
