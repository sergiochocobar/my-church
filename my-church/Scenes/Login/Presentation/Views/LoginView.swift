//
//  LoginView.swift
//  my-church
//
//  Created by Sergio Chocobar on 08/03/2026.
//


import UIKit

protocol LoginViewDelegate: AnyObject {
    func loginView(_ loginView: LoginView, didChangeEmail email: String?)
    func loginView(_ loginView: LoginView, didChangePassword password: String?)
    func loginViewDidTapLogin(_ loginView: LoginView)
    func loginViewDidTapRegister(_ loginView: LoginView)
    func loginViewDidTapForgotPassword(_ loginView: LoginView)
}

final class LoginView: UIView {

    weak var delegate: LoginViewDelegate?

    let emailTextField: UITextField = {
        let textField = UITextField()
        textField.translatesAutoresizingMaskIntoConstraints = false
        textField.placeholder = "Email"
        textField.borderStyle = .roundedRect
        textField.keyboardType = .emailAddress
        textField.autocapitalizationType = .none
        textField.autocorrectionType = .no
        textField.textContentType = .emailAddress
        textField.returnKeyType = .next
        return textField
    }()

    let passwordTextField: UITextField = {
        let textField = UITextField()
        textField.translatesAutoresizingMaskIntoConstraints = false
        textField.placeholder = "Contraseña"
        textField.borderStyle = .roundedRect
        textField.isSecureTextEntry = true
        textField.textContentType = .password
        textField.returnKeyType = .done
        return textField
    }()

    let loginButton: UIButton = {
        let button = UIButton(type: .system)
        button.translatesAutoresizingMaskIntoConstraints = false
        button.setTitle("Iniciar sesión", for: .normal)
        button.titleLabel?.font = .preferredFont(forTextStyle: .headline)
        return button
    }()

    let registerButton: UIButton = {
        let button = UIButton(type: .system)
        button.translatesAutoresizingMaskIntoConstraints = false
        button.setTitle("Registrarme", for: .normal)
        return button
    }()

    let forgotPasswordButton: UIButton = {
        let button = UIButton(type: .system)
        button.translatesAutoresizingMaskIntoConstraints = false
        button.setTitle("Recordar contraseña", for: .normal)
        return button
    }()

    private let titleLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.text = "Iniciar sesión"
        label.font = .preferredFont(forTextStyle: .largeTitle)
        label.adjustsFontForContentSizeCategory = true
        return label
    }()

    private let messageLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.font = .preferredFont(forTextStyle: .footnote)
        label.numberOfLines = 0
        label.textAlignment = .center
        label.isHidden = true
        return label
    }()

    private let activityIndicator: UIActivityIndicatorView = {
        let indicator = UIActivityIndicatorView(style: .medium)
        indicator.translatesAutoresizingMaskIntoConstraints = false
        indicator.hidesWhenStopped = true
        return indicator
    }()

    private lazy var formStackView: UIStackView = {
        let stack = UIStackView(arrangedSubviews: [
            titleLabel,
            emailTextField,
            passwordTextField,
            loginButton,
            activityIndicator,
            messageLabel
        ])
        stack.translatesAutoresizingMaskIntoConstraints = false
        stack.axis = .vertical
        stack.spacing = 16
        return stack
    }()

    private lazy var linksStackView: UIStackView = {
        let stack = UIStackView(arrangedSubviews: [registerButton, forgotPasswordButton])
        stack.translatesAutoresizingMaskIntoConstraints = false
        stack.axis = .vertical
        stack.spacing = 8
        stack.alignment = .center
        return stack
    }()

    override init(frame: CGRect) {
        super.init(frame: frame)
        setupView()
        setupActions()
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    func setLoginButtonEnabled(_ isEnabled: Bool) {
        loginButton.isEnabled = isEnabled
        loginButton.alpha = isEnabled ? 1.0 : 0.5
    }

    func setLoading(_ isLoading: Bool) {
        if isLoading {
            activityIndicator.startAnimating()
        } else {
            activityIndicator.stopAnimating()
        }

        loginButton.isEnabled = !isLoading
        emailTextField.isEnabled = !isLoading
        passwordTextField.isEnabled = !isLoading
    }

    func showMessage(_ message: String, color: UIColor) {
        messageLabel.text = message
        messageLabel.textColor = color
        messageLabel.isHidden = false
    }

    private func setupView() {
        backgroundColor = .systemBackground

        addSubview(formStackView)
        addSubview(linksStackView)

        NSLayoutConstraint.activate([
            formStackView.leadingAnchor.constraint(equalTo: safeAreaLayoutGuide.leadingAnchor, constant: 24),
            formStackView.trailingAnchor.constraint(equalTo: safeAreaLayoutGuide.trailingAnchor, constant: -24),
            formStackView.centerYAnchor.constraint(equalTo: centerYAnchor, constant: -60),

            loginButton.heightAnchor.constraint(equalToConstant: 44),

            linksStackView.topAnchor.constraint(equalTo: formStackView.bottomAnchor, constant: 20),
            linksStackView.leadingAnchor.constraint(equalTo: formStackView.leadingAnchor),
            linksStackView.trailingAnchor.constraint(equalTo: formStackView.trailingAnchor)
        ])
    }

    private func setupActions() {
        loginButton.addTarget(self, action: #selector(didTapLogin), for: .touchUpInside)
        registerButton.addTarget(self, action: #selector(didTapRegister), for: .touchUpInside)
        forgotPasswordButton.addTarget(self, action: #selector(didTapForgotPassword), for: .touchUpInside)

        emailTextField.addTarget(self, action: #selector(emailDidChange), for: .editingChanged)
        passwordTextField.addTarget(self, action: #selector(passwordDidChange), for: .editingChanged)
    }

    @objc private func didTapLogin() {
        delegate?.loginViewDidTapLogin(self)
    }

    @objc private func didTapRegister() {
        delegate?.loginViewDidTapRegister(self)
    }

    @objc private func didTapForgotPassword() {
        delegate?.loginViewDidTapForgotPassword(self)
    }

    @objc private func emailDidChange() {
        delegate?.loginView(self, didChangeEmail: emailTextField.text)
    }

    @objc private func passwordDidChange() {
        delegate?.loginView(self, didChangePassword: passwordTextField.text)
    }
}
