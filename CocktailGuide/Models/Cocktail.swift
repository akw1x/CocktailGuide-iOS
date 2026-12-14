//
//  Cocktail.swift
//  CocktailGuide
//
//  Created by Адель Кикбай on 10.12.2026.
//

import Foundation

// Root API response from TheCocktailDB
struct CocktailResponse: Codable {
    let drinks: [Cocktail]?
}

// Single cocktail model
struct Cocktail: Codable {
    let id: String
    let name: String
    let category: String?
    let alcoholic: String?
    let glass: String?
    let instructions: String?
    let thumbnailURL: String?
    
    let ingredient1: String?
    let ingredient2: String?
    let ingredient3: String?
    let ingredient4: String?
    let ingredient5: String?
    let ingredient6: String?
    let ingredient7: String?
    let ingredient8: String?
    let ingredient9: String?
    let ingredient10: String?
    
    let measure1: String?
    let measure2: String?
    let measure3: String?
    let measure4: String?
    let measure5: String?
    let measure6: String?
    let measure7: String?
    let measure8: String?
    let measure9: String?
    let measure10: String?
    
    enum CodingKeys: String, CodingKey {
        case id = "idDrink"
        case name = "strDrink"
        case category = "strCategory"
        case alcoholic = "strAlcoholic"
        case glass = "strGlass"
        case instructions = "strInstructions"
        case thumbnailURL = "strDrinkThumb"
        
        case ingredient1 = "strIngredient1"
        case ingredient2 = "strIngredient2"
        case ingredient3 = "strIngredient3"
        case ingredient4 = "strIngredient4"
        case ingredient5 = "strIngredient5"
        case ingredient6 = "strIngredient6"
        case ingredient7 = "strIngredient7"
        case ingredient8 = "strIngredient8"
        case ingredient9 = "strIngredient9"
        case ingredient10 = "strIngredient10"
        
        case measure1 = "strMeasure1"
        case measure2 = "strMeasure2"
        case measure3 = "strMeasure3"
        case measure4 = "strMeasure4"
        case measure5 = "strMeasure5"
        case measure6 = "strMeasure6"
        case measure7 = "strMeasure7"
        case measure8 = "strMeasure8"
        case measure9 = "strMeasure9"
        case measure10 = "strMeasure10"
    }
    
    // All non-empty ingredients with their measures
    var ingredients: [Ingredient] {
        let rawPairs: [(String?, String?)] = [
            (ingredient1, measure1),
            (ingredient2, measure2),
            (ingredient3, measure3),
            (ingredient4, measure4),
            (ingredient5, measure5),
            (ingredient6, measure6),
            (ingredient7, measure7),
            (ingredient8, measure8),
            (ingredient9, measure9),
            (ingredient10, measure10)
        ]
        
        var result: [Ingredient] = []
        
        for (ingredient, measure) in rawPairs {
            guard let name = ingredient?.trimmingCharacters(in: .whitespacesAndNewlines),
                  !name.isEmpty else {
                continue
            }
            
            let cleanMeasure = measure?.trimmingCharacters(in: .whitespacesAndNewlines) ?? ""
            result.append(Ingredient(name: name, measure: cleanMeasure))
        }
        
        return result
    }
    
    // Ingredients as text lines for the detail screen
    var formattedIngredients: [String] {
        var result: [String] = []
        
        for ingredient in ingredients {
            if ingredient.measure.isEmpty {
                result.append("• " + ingredient.name)
            } else {
                result.append("• " + ingredient.name + " — " + ingredient.measure)
            }
        }
        
        return result
    }
    
    var isAlcoholic: Bool {
        return alcoholic?.lowercased() == "alcoholic"
    }
}

// One ingredient with its measure
struct Ingredient {
    let name: String
    let measure: String
}
