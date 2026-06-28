//
//  LoginDependencyResolver.swift
//  my-church
//
//  Created by Sergio Chocobar on 08/03/2026.
//

import UIKit

final class LoginDependencyResolver: LoginDependencyResolverProtocol {

    func resolveViewController() -> UIViewController {
        let viewController = LoginViewController()
        let repository = LoginRepository()
        let useCase = LoginUseCase(repository: repository)
        let presenter = LoginPresenter(controller: viewController, useCase: useCase)

        viewController.presenter = presenter
        return viewController
    }
}
