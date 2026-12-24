import Presentation
import UIKit

final class AppCoordinator {

    private let window: UIWindow

    init(window: UIWindow) {
        self.window = window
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
        UIView.transition(with: window, duration: 0.3, options: .transitionCrossDissolve) {
            self.window.rootViewController = loginViewController
        }
    }
}
