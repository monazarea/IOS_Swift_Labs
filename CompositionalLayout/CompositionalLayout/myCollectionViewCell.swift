import UIKit
class myCollectionViewCell: UICollectionViewCell {
    
    private let restaurantImageView: UIImageView = {
        let iv = UIImageView()
        iv.contentMode = .scaleAspectFill
        iv.clipsToBounds = true
        iv.layer.cornerRadius = 10
        iv.backgroundColor = .systemGray6
        return iv
    }()
    
    private let stackView: UIStackView = {
        let sv = UIStackView()
        sv.axis = .vertical
        sv.spacing = 4
        sv.alignment = .leading
        return sv
    }()
    
    let titleLabel = UILabel()
    let metaLabel = UILabel()
    let descLabel = UILabel()
    let locationLabel = UILabel()
    let promoLabel = UILabel()

    override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
    }

    private func setupUI() {
        titleLabel.font = .boldSystemFont(ofSize: 16)
        metaLabel.font = .systemFont(ofSize: 12)
        descLabel.font = .systemFont(ofSize: 12)
        descLabel.textColor = .gray
        locationLabel.font = .systemFont(ofSize: 12)
        locationLabel.textColor = .gray
        
        promoLabel.font = .boldSystemFont(ofSize: 10)
        promoLabel.textColor = .orange
        
        [titleLabel, metaLabel, descLabel, locationLabel, promoLabel].forEach { stackView.addArrangedSubview($0) }
        
        [restaurantImageView, stackView].forEach { contentView.addSubview($0) }
        
        restaurantImageView.translatesAutoresizingMaskIntoConstraints = false
        stackView.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            restaurantImageView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 10),
            restaurantImageView.centerYAnchor.constraint(equalTo: contentView.centerYAnchor),
            restaurantImageView.widthAnchor.constraint(equalToConstant: 100),
            restaurantImageView.heightAnchor.constraint(equalToConstant: 120),
            
            stackView.leadingAnchor.constraint(equalTo: restaurantImageView.trailingAnchor, constant: 15),
            stackView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -10),
            stackView.centerYAnchor.constraint(equalTo: contentView.centerYAnchor)
        ])
    }

    func configure(with restaurant: Restaurant) {
        titleLabel.text = restaurant.name
        metaLabel.text = restaurant.metadata
        descLabel.text = restaurant.description
        locationLabel.text = restaurant.location
        promoLabel.text = restaurant.promo
        restaurantImageView.image = UIImage(named: restaurant.imageName)
    }

    required init?(coder: NSCoder) { fatalError() }
}
