//
//  StepBuilder.swift
//  CocktailGuide
//
//  Created by Адель Кикбай on 14.12.2026.
//
import Foundation

struct StepBuilder {
    
    // MARK: - Properties
    private let timerWords = ["shake", "stir", "blend", "chill", "wait", "muddle"]
    
    // MARK: - Methods
    func buildSteps(for cocktail: Cocktail) -> [CookingStep] {
        var steps: [CookingStep] = []

        for ingredient in cocktail.ingredients {
            var text = "Prepare " + ingredient.name + "."
            if !ingredient.measure.isEmpty {
                text = "Measure " + ingredient.measure + " of " + ingredient.name + "."
            }
            let imageURL = ingredientImageURL(for: ingredient.name)
            steps.append(CookingStep(instruction: text, timerSeconds: nil, imageURL: imageURL))
        }

        let instructions = cocktail.instructions ?? ""
        let sentences = instructions.components(separatedBy: ". ")

        for sentence in sentences {
            var text = sentence.trimmingCharacters(in: .whitespacesAndNewlines)
            if text.isEmpty {
                continue
            }
            if !text.hasSuffix(".") && !text.hasSuffix("!") {
                text += "."
            }
            steps.append(CookingStep(instruction: text,
                                     timerSeconds: findTimerSeconds(in: text),
                                     imageURL: cocktail.thumbnailURL))
        }

        if steps.isEmpty {
            steps.append(CookingStep(instruction: "No instructions available.", timerSeconds: nil, imageURL: nil))
        }

        return steps
    }

    private func ingredientImageURL(for name: String) -> String {
        let encodedName = name.addingPercentEncoding(withAllowedCharacters: .urlPathAllowed) ?? name
        return "https://www.thecocktaildb.com/images/ingredients/" + encodedName + "-Medium.png"
    }
    
    private func findTimerSeconds(in text: String) -> Int? {
        let lowercasedText = text.lowercased()
        let words = lowercasedText.components(separatedBy: " ")
        
        if words.count > 1 {
            for index in 1..<words.count {
                if let number = Int(words[index - 1]) {
                    if words[index].hasPrefix("second") {
                        return number
                    }
                    if words[index].hasPrefix("minute") {
                        return number * 60
                    }
                }
            }
        }
        
        for word in timerWords {
            if lowercasedText.contains(word) {
                return defaultSeconds(for: word)
            }
        }
        
        return nil
    }
    
    private func defaultSeconds(for word: String) -> Int {
        switch word {
        case "muddle":
            return 10
        case "shake":
            return 15
        case "stir", "blend":
            return 20
        default:
            return 60
        }
    }
}
