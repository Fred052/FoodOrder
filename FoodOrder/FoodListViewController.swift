//
//  FoodListViewController.swift
//  FoodOrder
//
//  Created by Ferid Suleymanzade on 21.07.26.
//

import UIKit

class FoodListViewController: UIViewController {
    
    var foodTypes: [FoodType] = []
    
    private var collectionView: UICollectionView = {
        let layout = UICollectionViewFlowLayout()
        layout.scrollDirection = .vertical
        layout.itemSize = CGSize(width: 170, height: 170)
        layout.minimumLineSpacing = 15
        layout.minimumInteritemSpacing = 15
        
        let cv = UICollectionView(frame: .zero, collectionViewLayout: layout)
        cv.translatesAutoresizingMaskIntoConstraints = false
        return cv
        
    }()
    
    private func showAddedToCartAlert() {
        let popupVC = AddedToCartViewController()
        
        popupVC.modalPresentationStyle = .overFullScreen
        popupVC.modalTransitionStyle = .crossDissolve
        
        present(popupVC, animated: true)
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        view.backgroundColor = .white
        
        
        
        title = "Foods"
        
        setupCollectionView()
        
    }
    
    private func setupCollectionView() {
        view.addSubview(collectionView)
        
        collectionView.dataSource = self
        
        
        
        collectionView.register(FoodCollectionViewCell.self, forCellWithReuseIdentifier: "FoodCell")
        
        
        NSLayoutConstraint.activate([
            collectionView.topAnchor.constraint(equalTo: view.topAnchor),
            collectionView.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 15),
            collectionView.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -15),
            collectionView.bottomAnchor.constraint(equalTo: view.bottomAnchor)
        ])
    }
}


extension FoodListViewController: UICollectionViewDataSource {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return foodTypes.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "FoodCell", for: indexPath) as! FoodCollectionViewCell
        
        let food = foodTypes[indexPath.item]
        cell.nameLabel.text = food.name
        cell.priceLabel.text = "\(food.price) $"
        cell.imageView.image = UIImage(named: food.image)
        
        cell.showPlusButton(true)
        
        cell.onPlusButtonTapped = { [weak self] in
            
            CartManagar.shared.add(food)
            self?.showAddedToCartAlert()
        }
        
        return cell
    }
    
    
    
}
