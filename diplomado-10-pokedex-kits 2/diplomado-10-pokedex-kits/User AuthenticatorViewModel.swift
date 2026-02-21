//
//  User AuthenticatorViewModel.swift
//  diplomado-10-pokedex-kits
//
//  Created by Adrian Gutierrez on 30/01/26.
//

import LocalAuthentication
import Foundation

protocol UserAuthenticationViewModelDelegate: AnyObject {
    func authenticationDidSucceed()
    func authenticationDidFail(error: String)
}

class UserAuthenticationViewModel {
    weak var delegate: UserAuthenticationViewModelDelegate?
    
    func authenticateUser() {
        let context = LAContext()
        var error: NSError?
        
        if context.canEvaluatePolicy(.deviceOwnerAuthenticationWithBiometrics, error: &error) {
            let reason = "Identify to view pokemon"
            
            context.evaluatePolicy(.deviceOwnerAuthenticationWithBiometrics, localizedReason: reason) { [weak self] success, error in
                DispatchQueue.main.async {
                    if success {
                        self?.delegate?.authenticationDidSucceed()
                    } else {
                        let errorMessage = error?.localizedDescription ?? "Authentication failed"
                        self?.delegate?.authenticationDidFail(error: errorMessage)
                    }
                }
            }
        } else {
            let errorMessage = error?.localizedDescription ?? "Biometrics not available"
            delegate?.authenticationDidFail(error: errorMessage)
        }
    }
}
