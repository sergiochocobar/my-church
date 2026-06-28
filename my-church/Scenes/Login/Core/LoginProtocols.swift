//
//  LoginProtocols.swift
//  my-church
//
//  Created by Sergio Chocobar on 08/03/2026.
//

import UIKit

protocol LoginViewControllerProtocol: AnyObject {
    func attachView(_ view: UIView)
    func setLoginButtonEnabled(_ isEnabled: Bool)
    func showLoading(_ isLoading: Bool)
    func showError(message: String)
    func showSuccess(message: String)
    func navigateToHome()
    func navigateToRegister()
    func navigateToForgotPassword()
}

protocol LoginPresenterProtocol {
    func didLoad()
    func didChangeEmail(_ text: String?)
    func didChangePassword(_ text: String?)
    func didTapLogin()
    func didTapRegister()
    func didTapForgotPassword()
}

protocol LoginUseCaseProtocol {
    func execute(email: String, password: String, completion: @escaping (Result<Void, LoginError>) -> Void)
}

protocol LoginRepositoryProtocol {
    func login(email: String, password: String, completion: @escaping (Result<Void, LoginError>) -> Void)
}

protocol LoginDependencyResolverProtocol {
    func resolveViewController() -> UIViewController
}

enum LoginError: LocalizedError {
    case invalidEmail
    case invalidPassword
    case invalidCredentials
    case generic

    var errorDescription: String? {
        switch self {
        case .invalidEmail:
            return "Ingresá un email válido."
        case .invalidPassword:
            return "La contraseña debe tener al menos 6 caracteres."
        case .invalidCredentials:
            return "Email o contraseña incorrectos."
        case .generic:
            return "No pudimos iniciar sesión. Intentá nuevamente."
        }
    }
}
