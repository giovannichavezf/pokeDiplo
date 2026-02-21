//
//  FavoritePokemonDetailViewController.swift
//  diplomado-10-pokedex-kits
//
//  Created by Alejandro Mendoza on 24/01/26.
//

import UIKit
import PhotosUI
import Lottie

class FavoritePokemonDetailViewController: UIViewController {
    private var viewModel: FavoriteDetailPokemonViewModel
    private var animation: Int = 0
    
    private lazy var pokemonImageView: UIImageView = {
        let pokemonImage = UIImage(systemName: "cat")
        let pokemonImageView = UIImageView(image: pokemonImage)
        pokemonImageView.translatesAutoresizingMaskIntoConstraints = false
        return pokemonImageView
    }()
    
    init(pokemon: Pokemon) {
        viewModel = FavoriteDetailPokemonViewModel(pokemon: pokemon)
        super.init(nibName: nil, bundle: nil)
        viewModel.delegate = self
    }
    
    required init?(coder: NSCoder) {
        fatalError("programmatic viewController")
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupView()
    }
    
    private func setupView() {
        view.backgroundColor = .systemBackground
        view.addSubview(pokemonImageView)

        var animatePokemonButtonConfiguration = UIButton.Configuration.tinted()
        animatePokemonButtonConfiguration.title = "Animate"
        let animatePokemonButton = UIButton(configuration: animatePokemonButtonConfiguration)
        animatePokemonButton.translatesAutoresizingMaskIntoConstraints = false
        animatePokemonButton.addTarget(self, action: #selector(animatePokemonButtonTapped), for: .touchUpInside)
        view.addSubview(animatePokemonButton)

        var capturePokemonButtonConfiguration = UIButton.Configuration.filled()
        capturePokemonButtonConfiguration.title = "Capture"
        let capturePokemonButton = UIButton(configuration: capturePokemonButtonConfiguration)
        capturePokemonButton.translatesAutoresizingMaskIntoConstraints = false
        capturePokemonButton.addTarget(self, action: #selector(capturePokemonButtonTapped), for: .touchUpInside)
        view.addSubview(capturePokemonButton)

        let animationView = LottieAnimationView(name: "jumping_pokeball")
        animationView.translatesAutoresizingMaskIntoConstraints = false
        animationView.contentMode = .scaleAspectFit
        animationView.loopMode = .loop
        animationView.play()
        view.addSubview(animationView)
        
        NSLayoutConstraint.activate([
            pokemonImageView.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            pokemonImageView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: -8),
            
            animatePokemonButton.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor, constant: -50),
            animatePokemonButton.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            
            capturePokemonButton.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor),
            capturePokemonButton.centerXAnchor.constraint(equalTo: view.centerXAnchor),

            animationView.centerYAnchor.constraint(equalTo: view.centerYAnchor),
            animationView.centerXAnchor.constraint(equalTo: view.centerXAnchor),
        ])
    }
    
    @objc
    private func capturePokemonButtonTapped() {
        #if targetEnvironment(simulator)

        let photoPicker = viewModel.getPhotoPicker()
        present(photoPicker, animated: true)
        #else

        let imagePicker = viewModel.getCameraPicker()
        present(imagePicker, animated: true)
        #endif
    }
    
    @objc
    private func animatePokemonButtonTapped() {
        UIView.animate(withDuration: 1, delay: 0, usingSpringWithDamping: 0.5, initialSpringVelocity: 5) {
            switch self.animation {
            case 0:
                self.pokemonImageView.transform = CGAffineTransform(scaleX: 2, y: 2)
                self.pokemonImageView.alpha = 0.1
            case 1:
                self.pokemonImageView.transform = .identity
                self.pokemonImageView.alpha = 1
            case 2:
                self.pokemonImageView.transform = CGAffineTransform(translationX: 0, y: 100)
                self.pokemonImageView.backgroundColor = .purple
            case 3:
                self.pokemonImageView.transform = .identity
                self.pokemonImageView.backgroundColor = .clear
            case 4:
                self.pokemonImageView.transform = CGAffineTransform(rotationAngle: .pi)
            case 5:
                self.pokemonImageView.transform = .identity
                
            default:
                break
            }
        } completion: { _ in
            self.animation = self.animation >= 5 ? 0 : self.animation + 1
        }
    }
}

extension FavoritePokemonDetailViewController: FavoriteDetailPokemonViewModelDelegate {
    func didSelectImage(_ image: UIImage) {
        pokemonImageView.image = image
    }
    
    func pickerDidFinish() {
        dismiss(animated: true)
    }
}
