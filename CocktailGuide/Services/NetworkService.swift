import Foundation

struct NetworkService {

    // MARK: - Properties
    private let baseURL = "https://www.thecocktaildb.com/api/json/v1/1/search.php"

    // MARK: - Requests
    func fetchCocktails(searchQuery: String, completion: @escaping ([Cocktail]?, String?) -> Void) {
        var urlString = baseURL + "?f=m"

        if !searchQuery.isEmpty {
            let encodedQuery = searchQuery.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed) ?? searchQuery
            urlString = baseURL + "?s=" + encodedQuery
        }

        guard let url = URL(string: urlString) else {
            completion(nil, "Invalid URL.")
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
                    completion(nil, "No data received.")
                }
                return
            }

            do {
                let result = try JSONDecoder().decode(CocktailResponse.self, from: data)
                DispatchQueue.main.async {
                    completion(result.drinks ?? [], nil)
                }
            } catch {
                DispatchQueue.main.async {
                    completion(nil, "Failed to load cocktails.")
                }
            }
        }.resume()
    }
}
