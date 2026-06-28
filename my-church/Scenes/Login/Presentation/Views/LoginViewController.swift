//
//  LoginViewController.swift
//  my-church
//
//  Created by Sergio Chocobar on 26/02/2026.
//

import UIKit

final class LoginViewController: UIViewController {

    var presenter: LoginPresenterProtocol?

    private let contentView = LoginView()

    override func loadView() {
        view = contentView
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        contentView.delegate = self
        presenter?.didLoad()
    }
}

extension LoginViewController: LoginViewControllerProtocol {

    func attachView(_ view: UIView) {
        self.view = view
    }

    func setLoginButtonEnabled(_ isEnabled: Bool) {
        contentView.setLoginButtonEnabled(isEnabled)
    }

    func showLoading(_ isLoading: Bool) {
        contentView.setLoading(isLoading)
    }

    func showError(message: String) {
        contentView.showMessage(message, color: .systemRed)
    }

    func showSuccess(message: String) {
        contentView.showMessage(message, color: .systemGreen)
    }

    func navigateToHome() {
        // Placeholder para flujo posterior. Se mantiene un feedback local por ahora.
    }

    func navigateToRegister() {
        showMessageAlert(title: "Registro", message: "Acá podés navegar al flujo de registro.")
    }

    func navigateToForgotPassword() {
        showMessageAlert(title: "Recuperar contraseña", message: "Acá podés navegar al flujo de recuperación.")
    }

    private func showMessageAlert(title: String, message: String) {
        let alert = UIAlertController(title: title, message: message, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "Aceptar", style: .default))
        present(alert, animated: true)
    }
}

extension LoginViewController: LoginViewDelegate {

    func loginView(_ loginView: LoginView, didChangeEmail email: String?) {
        presenter?.didChangeEmail(email)
    }

    func loginView(_ loginView: LoginView, didChangePassword password: String?) {
        presenter?.didChangePassword(password)
    }

    func loginViewDidTapLogin(_ loginView: LoginView) {
        presenter?.didTapLogin()
    }

    func loginViewDidTapRegister(_ loginView: LoginView) {
        presenter?.didTapRegister()
    }

    func loginViewDidTapForgotPassword(_ loginView: LoginView) {
        presenter?.didTapForgotPassword()
    }
}
