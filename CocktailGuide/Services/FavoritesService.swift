//
//  FavoritesService.swift
//  CocktailGuide
//
//  Created by Адель Кикбай on 14.12.2026.
//

import Foundation

struct FavoritesService {

    // MARK: - Properties
    private let key = "favoriteCocktailIDs"

    // MARK: - Methods
    func getFavoriteIDs() -> [String] {
        return UserDefaults.standard.stringArray(forKey: key) ?? []
    }

    func isFavorite(id: String) -> Bool {
        return getFavoriteIDs().contains(id)
    }

    func toggleFavorite(id: String) {
        var ids = getFavoriteIDs()

        if let index = ids.firstIndex(of: id) {
            ids.remove(at: index)
        } else {
            ids.append(id)
        }

        UserDefaults.standard.set(ids, forKey: key)
    }
}
