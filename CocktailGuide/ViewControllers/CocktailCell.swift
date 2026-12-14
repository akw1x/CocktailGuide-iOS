//
//  CocktailCell.swift
//  CocktailGuide
//
//  Created by Адель Кикбай on 10.12.2026.
//

import UIKit
import Kingfisher

class CocktailCell: UITableViewCell {
    
    // MARK: - Outlets
    @IBOutlet private weak var thumbnailImageView: UIImageView!
    @IBOutlet private weak var nameLabel: UILabel!
    @IBOutlet private weak var categoryLabel: UILabel!
    @IBOutlet private weak var statusBadgeLabel: UILabel!
    
    // MARK: - Lifecycle
    override func awakeFromNib() {
        super.awakeFromNib()
        thumbnailImageView.layer.cornerRadius = 10
        thumbnailImageView.clipsToBounds = true
        
        statusBadgeLabel.layer.cornerRadius = 6
        statusBadgeLabel.clipsToBounds = true
    }
    
    override func prepareForReuse() {
        super.prepareForReuse()
        thumbnailImageView.kf.cancelDownloadTask()
        thumbnailImageView.image = nil
    }
    
    // MARK: - Setup Cell
    func configure(with cocktail: Cocktail) {
        nameLabel.text = cocktail.name
        categoryLabel.text = cocktail.category ?? "Cocktail"
        
        let status = cocktail.alcoholic ?? "Unknown"
        statusBadgeLabel.text = "  \(status)  "
        
        if cocktail.isAlcoholic {
            statusBadgeLabel.textColor = .systemBlue
            statusBadgeLabel.backgroundColor = UIColor.systemBlue.withAlphaComponent(0.12)
        } else {
            statusBadgeLabel.textColor = .systemGreen
            statusBadgeLabel.backgroundColor = UIColor.systemGreen.withAlphaComponent(0.12)
        }
        
        if let urlString = cocktail.thumbnailURL, let url = URL(string: urlString) {
            thumbnailImageView.kf.setImage(
                with: url,
                placeholder: UIImage(systemName: "wineglass")
            )
        } else {
            thumbnailImageView.image = UIImage(systemName: "wineglass")
        }
    }
}
