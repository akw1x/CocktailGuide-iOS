//
//  NetworkService.swift
//  CocktailGuide
//
//  Created by Адель Кикбай on 10.12.2026.
//

import Foundation

class NetworkService {
    
    func fetchCocktails(searchQuery: String = "", completion: @escaping ([Cocktail]?, String?) -> Void) {
        let trimmedQuery = searchQuery.trimmingCharacters(in: .whitespacesAndNewlines)
        
        var urlString = "https://www.thecocktaildb.com/api/json/v1/1/search.php?f=m"
        if !trimmedQuery.isEmpty {
            let encoded = trimmedQuery.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed) ?? trimmedQuery
            urlString = "https://www.thecocktaildb.com/api/json/v1/1/search.php?s=\(encoded)"
        }
        
        guard let url = URL(string: urlString) else {
            DispatchQueue.main.async {
                completion(nil, "Invalid URL")
            }
            return
        }
        
        URLSession.shared.dataTask(with: url) { data, response, error in
            if let error = error {
                DispatchQueue.main.async {
                    completion(nil, error.localizedDescription)
                }
                return
            }
            
            guard let data = data else {
                DispatchQueue.main.async {
                    completion(nil, "No data received from server")
                }
                return
            }
            
            do {
                let decoded = try JSONDecoder().decode(CocktailResponse.self, from: data)
                let cocktails = decoded.drinks ?? []
                DispatchQueue.main.async {
                    completion(cocktails, nil)
                }
            } catch {
                DispatchQueue.main.async {
                    completion(nil, "Failed to parse JSON")
                }
            }
        }.resume()
    }
}
