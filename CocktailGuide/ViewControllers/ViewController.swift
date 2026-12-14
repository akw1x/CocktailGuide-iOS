
//
//  ViewController.swift
//  CocktailGuide
//
//  Created by Адель Кикбай on 03.12.2026.
//

import UIKit

class CocktailsListViewController: UIViewController {
    
    // MARK: - Outlets
    @IBOutlet private weak var tableView: UITableView!
    @IBOutlet private weak var activityIndicator: UIActivityIndicatorView!
    
    // MARK: - Properties
    private let networkService = NetworkService()
    private var allCocktails: [Cocktail] = []
    private var displayedCocktails: [Cocktail] = []
    
    // MARK: - Lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()
        setupTableView()
        loadCocktails()
    }
    
    // MARK: - Setup
    private func setupTableView() {
        tableView.dataSource = self
        tableView.delegate = self
        tableView.rowHeight = 90
    }
    
    // MARK: - Load Data
    private func loadCocktails(query: String = "") {
        activityIndicator.startAnimating()
        
        networkService.fetchCocktails(searchQuery: query) { cocktails, errorMessage in
            self.activityIndicator.stopAnimating()
            
            if let errorMessage = errorMessage {
                self.showMessage(errorMessage)
                return
            }
            
            let items = cocktails ?? []
            self.allCocktails = items
            self.displayedCocktails = items
            self.tableView.reloadData()
            
            if items.isEmpty {
                self.showMessage("No cocktails found.")
            } else {
                self.tableView.backgroundView = nil
            }
        }
    }
    
    private func showMessage(_ text: String) {
        let label = UILabel()
        label.text = text
        label.textColor = .secondaryLabel
        label.textAlignment = .center
        label.numberOfLines = 0
        tableView.backgroundView = label
    }
}

// MARK: - UITableViewDataSource
extension CocktailsListViewController: UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return displayedCocktails.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        guard let cell = tableView.dequeueReusableCell(withIdentifier: "CocktailCell", for: indexPath) as? CocktailCell else {
            return UITableViewCell()
        }
        let cocktail = displayedCocktails[indexPath.row]
        cell.configure(with: cocktail)
        return cell
    }
}

// MARK: - UITableViewDelegate
extension CocktailsListViewController: UITableViewDelegate {
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        tableView.deselectRow(at: indexPath, animated: true)
    }
}
