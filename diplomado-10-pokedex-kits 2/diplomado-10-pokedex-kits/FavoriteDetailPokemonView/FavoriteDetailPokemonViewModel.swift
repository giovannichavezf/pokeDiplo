//
//  FavoriteDetailPokemonViewModel.swift
//  diplomado-10-pokedex-kits
//
//  Created by Alejandro Mendoza on 24/01/26.
//

import UIKit
import PhotosUI

protocol FavoriteDetailPokemonViewModelDelegate: AnyObject {
    func didSelectImage(_ image: UIImage)
    func pickerDidFinish()
}

class FavoriteDetailPokemonViewModel: NSObject {
    private let pokemon: Pokemon
    weak var delegate: FavoriteDetailPokemonViewModelDelegate?
    
    init(pokemon: Pokemon) {
        self.pokemon = pokemon
    }
    
    func getPhotoPicker() -> PHPickerViewController {
        var photoPickerConfiguration = PHPickerConfiguration()
        photoPickerConfiguration.filter = .images
        photoPickerConfiguration.selectionLimit = 1
        
        let photoPicker = PHPickerViewController(configuration: photoPickerConfiguration)
        photoPicker.delegate = self
        return photoPicker
    }

    func getCameraPicker() -> UIImagePickerController {
        let imagePicker = UIImagePickerController()
        imagePicker.sourceType = .camera
        imagePicker.delegate = self
        return imagePicker
    }
}

// MARK: - Image Picker Delegates
extension FavoriteDetailPokemonViewModel: UIImagePickerControllerDelegate, UINavigationControllerDelegate {
    func imagePickerController(_ picker: UIImagePickerController, didFinishPickingMediaWithInfo info: [UIImagePickerController.InfoKey : Any]) {
        
        delegate?.pickerDidFinish()
        
        guard let image = info[.originalImage] as? UIImage else {
            return
        }

        delegate?.didSelectImage(image)
    }
    
    func imagePickerControllerDidCancel(_ picker: UIImagePickerController) {
        delegate?.pickerDidFinish()
    }
}

extension FavoriteDetailPokemonViewModel: PHPickerViewControllerDelegate {
    func picker(_ picker: PHPickerViewController, didFinishPicking results: [PHPickerResult]) {
        delegate?.pickerDidFinish()
        
        guard let itemProvider = results.first?.itemProvider,
              itemProvider.canLoadObject(ofClass: UIImage.self)
        else { return }
        
        itemProvider.loadObject(ofClass: UIImage.self) { [weak self] image, error in
            guard let image = image as? UIImage,
                  error == nil
            else { return }
            
            DispatchQueue.main.async {
                self?.delegate?.didSelectImage(image)
            }
        }
    }
}
