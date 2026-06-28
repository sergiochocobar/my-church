//
//  LoginRepository.swift
//  my-church
//
//  Created by Sergio Chocobar on 08/03/2026.
//

import Foundation

final class LoginRepository: LoginRepositoryProtocol {

    func login(email: String, password: String, completion: @escaping (Result<Void, LoginError>) -> Void) {
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.6) {
            let normalizedEmail = email.trimmingCharacters(in: .whitespacesAndNewlines).lowercased()
            if normalizedEmail == "test@test.com", password == "123456" {
                completion(.success(()))
            } else {
                completion(.failure(.invalidCredentials))
            }
        }
    }
}
