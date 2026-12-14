import UIKit

class CocktailsListViewController: UIViewController {

    // MARK: - Outlets
    @IBOutlet private weak var tableView: UITableView!
    @IBOutlet private weak var activityIndicator: UIActivityIndicatorView!

    // MARK: - Properties
    private let networkService = NetworkService()
    private let favoritesService = FavoritesService()
    private var allCocktails: [Cocktail] = []   // loaded from API
    private var cocktails: [Cocktail] = []      // shown in the table after filters

    // Current filters
    private var searchText = ""
    private var drinkType: DrinkTypeFilter = .all
    private var favoritesOnly = false

    // MARK: - Lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()
        tableView.dataSource = self
        tableView.delegate = self
        loadCocktails()
    }

    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        // Favorites may have changed on the detail screen
        if !allCocktails.isEmpty {
            applyFilters()
        }
    }

    // MARK: - Loading
    private func loadCocktails() {
        activityIndicator.startAnimating()
        tableView.backgroundView = nil

        networkService.fetchCocktails(searchQuery: searchText) { cocktails, errorMessage in
            self.activityIndicator.stopAnimating()

            if let errorMessage = errorMessage {
                self.allCocktails = []
                self.cocktails = []
                self.tableView.reloadData()
                self.showMessage(errorMessage)
                return
            }

            self.allCocktails = cocktails ?? []
            self.applyFilters()
        }
    }

    // MARK: - Filtering
    private func applyFilters() {
        var result: [Cocktail] = []

        for cocktail in allCocktails {
            if favoritesOnly && !favoritesService.isFavorite(id: cocktail.id) {
                continue
            }

            switch drinkType {
            case .all:
                result.append(cocktail)
            case .alcoholic:
                if cocktail.isAlcoholic {
                    result.append(cocktail)
                }
            case .nonAlcoholic:
                if !cocktail.isAlcoholic {
                    result.append(cocktail)
                }
            }
        }

        cocktails = result
        tableView.reloadData()

        if cocktails.isEmpty {
            showMessage("No cocktails found.")
        } else {
            tableView.backgroundView = nil
        }
    }

    // MARK: - Helpers
    private func showMessage(_ text: String) {
        let label = UILabel()
        label.text = text
        label.textAlignment = .center
        label.numberOfLines = 0
        tableView.backgroundView = label
    }

    // MARK: - Navigation
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        if segue.identifier == "showDetail" {
            guard let detailVC = segue.destination as? CocktailDetailViewController,
                  let cell = sender as? UITableViewCell,
                  let indexPath = tableView.indexPath(for: cell) else { return }

            detailVC.cocktail = cocktails[indexPath.row]

        } else if segue.identifier == "showFilter" {
            guard let navController = segue.destination as? UINavigationController,
                  let filterVC = navController.topViewController as? FilterViewController else { return }

            filterVC.delegate = self
            filterVC.searchText = searchText
            filterVC.drinkType = drinkType
            filterVC.favoritesOnly = favoritesOnly
        }
    }
}

// MARK: - UITableViewDataSource
extension CocktailsListViewController: UITableViewDataSource {

    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return cocktails.count
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "CocktailCell", for: indexPath) as! CocktailCell
        cell.configure(with: cocktails[indexPath.row])
        return cell
    }
}

// MARK: - UITableViewDelegate
extension CocktailsListViewController: UITableViewDelegate {

    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        tableView.deselectRow(at: indexPath, animated: true)
    }
}

// MARK: - CocktailFilterDelegate
extension CocktailsListViewController: CocktailFilterDelegate {

    func didApplyFilters(searchText: String, drinkType: DrinkTypeFilter, favoritesOnly: Bool) {
        self.drinkType = drinkType
        self.favoritesOnly = favoritesOnly

        let newText = searchText.trimmingCharacters(in: .whitespacesAndNewlines)

        if newText != self.searchText {
            // New search text: load from API again
            self.searchText = newText
            loadCocktails()
        } else {
            // Same text: only filter the loaded list
            applyFilters()
        }
    }
}
