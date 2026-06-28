import Foundation

final class LoginPresenter: LoginPresenterProtocol {

    private weak var controller: LoginViewControllerProtocol?
    private let useCase: LoginUseCaseProtocol

    private var email: String = ""
    private var password: String = ""

    init(controller: LoginViewControllerProtocol, useCase: LoginUseCaseProtocol) {
        self.controller = controller
        self.useCase = useCase
    }

    func didLoad() {
        controller?.setLoginButtonEnabled(false)
    }

    func didChangeEmail(_ text: String?) {
        email = (text ?? "").trimmingCharacters(in: .whitespacesAndNewlines)
        updateLoginState()
    }

    func didChangePassword(_ text: String?) {
        password = text ?? ""
        updateLoginState()
    }

    func didTapLogin() {
        controller?.showLoading(true)

        useCase.execute(email: email, password: password) { [weak self] result in
            guard let self else { return }
            self.controller?.showLoading(false)

            switch result {
            case .success:
                self.controller?.showSuccess(message: "Inicio de sesión exitoso")
                self.controller?.navigateToHome()
            case let .failure(error):
                self.controller?.showError(message: error.localizedDescription)
            }
        }
    }

    func didTapRegister() {
        controller?.navigateToRegister()
    }

    func didTapForgotPassword() {
        controller?.navigateToForgotPassword()
    }

    private func updateLoginState() {
        let isEnabled = !email.isEmpty && !password.isEmpty
        controller?.setLoginButtonEnabled(isEnabled)
    }
}
