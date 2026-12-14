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
    }

    override func prepareForReuse() {
        super.prepareForReuse()
        thumbnailImageView.kf.cancelDownloadTask()
        thumbnailImageView.image = nil
    }

    // MARK: - Configuration
    func configure(with cocktail: Cocktail) {
        nameLabel.text = cocktail.name
        categoryLabel.text = cocktail.category ?? "Cocktail"
        statusBadgeLabel.text = cocktail.alcoholic ?? "Unknown"

        if cocktail.isAlcoholic {
            statusBadgeLabel.textColor = .systemBlue
        } else {
            statusBadgeLabel.textColor = .systemGreen
        }

        if let urlString = cocktail.thumbnailURL, let url = URL(string: urlString) {
            thumbnailImageView.kf.setImage(with: url, placeholder: UIImage(systemName: "wineglass"))
        } else {
            thumbnailImageView.image = UIImage(systemName: "wineglass")
        }
    }
}
