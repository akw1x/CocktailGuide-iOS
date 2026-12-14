//
//  FilterViewController.swift
//  CocktailGuide
//
//  Created by Адель Кикбай on 14.12.2026.
//

import UIKit

// MARK: - Delegate Protocol
protocol CocktailFilterDelegate: AnyObject {
    func didApplyFilters(searchText: String, drinkType: DrinkTypeFilter, favoritesOnly: Bool)
}

class FilterViewController: UIViewController {

    // MARK: - Outlets
    @IBOutlet private weak var searchTextField: UITextField!
    @IBOutlet private weak var drinkTypeSegmentedControl: UISegmentedControl!
    @IBOutlet private weak var favoritesSwitch: UISwitch!

    // MARK: - Properties
    weak var delegate: CocktailFilterDelegate?
    var searchText = ""
    var drinkType: DrinkTypeFilter = .all
    var favoritesOnly = false

    // MARK: - Lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()
        showCurrentFilters()
    }

    // MARK: - Setup
    private func showCurrentFilters() {
        searchTextField.text = searchText
        drinkTypeSegmentedControl.selectedSegmentIndex = drinkType.rawValue
        favoritesSwitch.isOn = favoritesOnly
    }

    // MARK: - Actions
    @IBAction private func cancelTapped(_ sender: UIBarButtonItem) {
        dismiss(animated: true)
    }

    @IBAction private func applyTapped(_ sender: UIBarButtonItem) {
        let text = searchTextField.text ?? ""
        let selectedType = DrinkTypeFilter(rawValue: drinkTypeSegmentedControl.selectedSegmentIndex) ?? .all

        delegate?.didApplyFilters(searchText: text,
                                  drinkType: selectedType,
                                  favoritesOnly: favoritesSwitch.isOn)
        dismiss(animated: true)
    }
}
