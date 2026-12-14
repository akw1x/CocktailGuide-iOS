//
//  CocktailDetailViewController.swift
//  CocktailGuide
//
//  Created by Адель Кикбай on 14.12.2026.
//

import UIKit
import Kingfisher

class CocktailDetailViewController: UIViewController {

    // MARK: - Outlets
    @IBOutlet private weak var cocktailImageView: UIImageView!
    @IBOutlet private weak var nameLabel: UILabel!
    @IBOutlet private weak var infoLabel: UILabel!
    @IBOutlet private weak var ingredientsLabel: UILabel!
    @IBOutlet private weak var instructionsLabel: UILabel!
    @IBOutlet private weak var favoriteButton: UIBarButtonItem!

    // MARK: - Properties
    var cocktail: Cocktail?
    private let favoritesService = FavoritesService()

    // MARK: - Lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()
        showCocktail()
        updateFavoriteButton()
    }

    // MARK: - Setup
    private func showCocktail() {
        guard let cocktail = cocktail else { return }

        title = cocktail.name
        nameLabel.text = cocktail.name
        infoLabel.text = (cocktail.category ?? "Cocktail") + " • " + (cocktail.glass ?? "Glass")
        ingredientsLabel.text = cocktail.formattedIngredients.joined(separator: "\n")
        instructionsLabel.text = cocktail.instructions ?? "No instructions."

        if let urlString = cocktail.thumbnailURL, let url = URL(string: urlString) {
            cocktailImageView.kf.setImage(with: url, placeholder: UIImage(systemName: "wineglass"))
        }
    }

    private func updateFavoriteButton() {
        guard let cocktail = cocktail else { return }

        if favoritesService.isFavorite(id: cocktail.id) {
            favoriteButton.image = UIImage(systemName: "heart.fill")
        } else {
            favoriteButton.image = UIImage(systemName: "heart")
        }
    }

    // MARK: - Actions
    @IBAction private func favoriteButtonTapped(_ sender: UIBarButtonItem) {
        guard let cocktail = cocktail else { return }
        favoritesService.toggleFavorite(id: cocktail.id)
        updateFavoriteButton()
    }
    
    // MARK: - Navigation
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        if segue.identifier == "showCooking" {
            guard let cookingVC = segue.destination as? CookingModeViewController else { return }
            cookingVC.cocktail = cocktail
        }
    }
}
