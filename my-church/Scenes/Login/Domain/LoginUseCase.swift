//
//  LoginUseCase.swift
//  my-church
//
//  Created by Sergio Chocobar on 08/03/2026.
//

import Foundation

final class LoginUseCase: LoginUseCaseProtocol {

    private let repository: LoginRepositoryProtocol

    init(repository: LoginRepositoryProtocol) {
        self.repository = repository
    }

    func execute(email: String,
                 password: String,
                 completion: @escaping (Result<Void, LoginError>) -> Void) {
        guard Self.isValidEmail(email) else {
            completion(.failure(.invalidEmail))
            return
        }

        guard Self.isValidPassword(password) else {
            completion(.failure(.invalidPassword))
            return
        }

        repository.login(email: email, password: password, completion: completion)
    }

    private static func isValidEmail(_ value: String) -> Bool {
        let emailRegex = #"^[A-Z0-9a-z._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}$"#
        return NSPredicate(format: "SELF MATCHES %@", emailRegex).evaluate(with: value)
    }

    private static func isValidPassword(_ value: String) -> Bool {
        value.count >= 6
    }
}
