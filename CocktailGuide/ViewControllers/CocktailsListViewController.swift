import UIKit

class CocktailsListViewController: UIViewController {

    // MARK: - Outlets
    @IBOutlet private weak var tableView: UITableView!
    @IBOutlet private weak var activityIndicator: UIActivityIndicatorView!

    // MARK: - Properties
    private let networkService = NetworkService()
    private var cocktails: [Cocktail] = []

    // MARK: - Lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()
        tableView.dataSource = self
        tableView.delegate = self
        loadCocktails(searchText: "")
    }

    // MARK: - Loading
    private func loadCocktails(searchText: String) {
        activityIndicator.startAnimating()
        tableView.backgroundView = nil

        networkService.fetchCocktails(searchQuery: searchText) { cocktails, errorMessage in
            self.activityIndicator.stopAnimating()

            if let errorMessage = errorMessage {
                self.showMessage(errorMessage)
                return
            }

            self.cocktails = cocktails ?? []
            self.tableView.reloadData()

            if self.cocktails.isEmpty {
                self.showMessage("No cocktails found.")
            }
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
