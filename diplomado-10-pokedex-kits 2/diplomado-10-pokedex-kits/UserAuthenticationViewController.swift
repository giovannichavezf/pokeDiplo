//
//  UserAuthenticationViewController.swift
//  diplomado-10-pokedex-kits
//
//  Created by Alejandro Mendoza on 24/01/26.
//

import UIKit

class UserAuthenticationViewController: UIViewController {
    
    private let viewModel = UserAuthenticationViewModel()

    init() {
        super.init(nibName: nil, bundle: nil)
        isModalInPresentation = true
        viewModel.delegate = self
    }
    
    required init?(coder: NSCoder) {
        fatalError("Programmatic viewcontroller")
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupView()
    }
   
    private func setupView() {
        view.backgroundColor = .systemBackground
        
        let containerStack = UIStackView()
        containerStack.translatesAutoresizingMaskIntoConstraints = false
        containerStack.axis = .vertical
        containerStack.spacing = 8
        
        let authLabel = UILabel()
        authLabel.translatesAutoresizingMaskIntoConstraints = false
        authLabel.adjustsFontForContentSizeCategory = true
        authLabel.font = UIFont.preferredFont(forTextStyle: .title1)
        authLabel.numberOfLines = 0
        authLabel.text = "Please authenticate"
        
        var authButtonConfiguration = UIButton.Configuration.filled()
        authButtonConfiguration.title = "Authenticate"
        
        let authButton = UIButton(configuration: authButtonConfiguration)
        authButton.translatesAutoresizingMaskIntoConstraints = false
        authButton.addTarget(self,
                             action: #selector(authButtonTapped),
                             for: .touchUpInside)
        
        view.addSubview(containerStack)
        
        containerStack.addArrangedSubview(authLabel)
        containerStack.addArrangedSubview(authButton)
        
        NSLayoutConstraint.activate([
            containerStack.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            containerStack.centerYAnchor.constraint(equalTo: view.centerYAnchor),
            containerStack.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 8),
            containerStack.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -8)
        ])
    }
    
    @objc
    private func authButtonTapped() {
        viewModel.authenticateUser()
    }
}

extension UserAuthenticationViewController: UserAuthenticationViewModelDelegate {
    func authenticationDidSucceed() {
        dismiss(animated: true)
    }
    
    func authenticationDidFail(error: String) {
        let alert = UIAlertController(title: "Authentication Failed", message: error, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "OK", style: .default))
        present(alert, animated: true)
    }
}
