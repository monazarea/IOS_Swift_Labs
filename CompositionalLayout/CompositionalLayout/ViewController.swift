import UIKit

class ViewController: UIViewController {
    
    var collectionView: UICollectionView!
        var dataSource: UICollectionViewDiffableDataSource<Int, Restaurant>!

        override func viewDidLoad() {
            super.viewDidLoad()
            setupCollectionView()
            configureDataSource()
            applyInitialSnapshot()
        }

    private func setupCollectionView() {
        let itemSize = NSCollectionLayoutSize(widthDimension: .fractionalWidth(1.0),
                                              heightDimension: .fractionalHeight(1.0))
        let item = NSCollectionLayoutItem(layoutSize: itemSize)
        
        item.contentInsets = NSDirectionalEdgeInsets(top: 5, leading: 10, bottom: 5, trailing: 10)

        let groupSize = NSCollectionLayoutSize(widthDimension: .fractionalWidth(1.0),
                                               heightDimension: .absolute(150))
        let group = NSCollectionLayoutGroup.horizontal(layoutSize: groupSize, subitems: [item])

        let section = NSCollectionLayoutSection(group: group)
        section.interGroupSpacing = 5 // Space between rows

        let layout = UICollectionViewCompositionalLayout(section: section)
        
        collectionView = UICollectionView(frame: view.bounds, collectionViewLayout: layout)
        view.addSubview(collectionView)
        
        collectionView.register(myCollectionViewCell.self, forCellWithReuseIdentifier: "myCell")
    }

    private func configureDataSource() {
            dataSource = UICollectionViewDiffableDataSource<Int, Restaurant>(collectionView: collectionView) {
                (collectionView, indexPath, product) -> UICollectionViewCell? in
                
                let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "myCell", for: indexPath) as! myCollectionViewCell
                cell.configure(with: product)
                return cell
            }
        }

        private func applyInitialSnapshot() {
            let data = [
                Restaurant(name: "Burger Point", metadata: "★ 4.0 • 20 mins • ₹200 for two", description: "Fast Food, American, Combo, Dessert...", location: "Sector 67", promo: "EXTRA 10% OFF + FREE DELIVERY", imageName: "burger"),
                Restaurant(name: "Pizza Hut", metadata: "★ 4.2 • 35 mins • ₹300 for two", description: "Pizza, Italian, Fast Food", location: "Sector 18", promo: "20% OFF | USE PIZZA20", imageName: "pizza"),
                Restaurant(name: "Sushi Zen", metadata: "★ 4.8 • 45 mins • ₹600 for two", description: "Japanese, Sushi, Seafood", location: "Downtown", promo: "FREE DELIVERY", imageName: "sushi"),
                Restaurant(name: "Taco Bell", metadata: "★ 3.9 • 25 mins • ₹250 for two", description: "Mexican, Fast Food, Tacos", location: "Mall Road", promo: "EXTRA 10% OFF", imageName: "taco"),
                Restaurant(name: "Curry House", metadata: "★ 4.5 • 40 mins • ₹400 for two", description: "North Indian, Curry, Biryani", location: "Civil Lines", promo: "FREE DESSERT", imageName: "curry"),
                Restaurant(name: "Healthy Bowls", metadata: "★ 4.7 • 30 mins • ₹350 for two", description: "Salads, Healthy, Vegan", location: "Green Park", promo: "FLAT ₹50 OFF", imageName: "salad"),
                Restaurant(name: "Dragon Wok", metadata: "★ 4.1 • 35 mins • ₹500 for two", description: "Chinese, Asian, Noodles", location: "Tech Park", promo: "BUY 1 GET 1", imageName: "noodles")
            ]

            var snapshot = NSDiffableDataSourceSnapshot<Int, Restaurant>()
            snapshot.appendSections([0])
            snapshot.appendItems(data)
            dataSource.apply(snapshot)
            
            
        }
}
