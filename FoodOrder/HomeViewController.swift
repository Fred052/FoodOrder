//
//  HomeViewController.swift
//  FoodOrder
//
//  Created by Ferid Suleymanzade on 18.07.26.
//

import UIKit

class HomeViewController: UIViewController {
    
    var items = [Foods]()
    
    private var collectionView: UICollectionView = {
        let layout = UICollectionViewFlowLayout()
        layout.scrollDirection = .vertical
        layout.itemSize = CGSize(width: 170, height: 170)
        layout.minimumLineSpacing = 15
        layout.minimumInteritemSpacing = 0
        
        
        let cv = UICollectionView(frame: .zero, collectionViewLayout: layout)
        cv.translatesAutoresizingMaskIntoConstraints = false
        cv.backgroundColor = .systemBackground
        return cv
    }()
    

    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupCollectionView()
        getFoodItems()
        
        title = "Home"
        
        
        view.backgroundColor = .white
        
        var config = UIButton.Configuration.plain()
        config.image = UIImage(systemName: "basket.fill")
        
        let basketButton = UIButton(configuration: config)
        basketButton.addTarget(self, action: #selector(basketTapped), for: .touchUpInside)
        
        self.navigationItem.rightBarButtonItem = UIBarButtonItem(customView: basketButton)
        
    }
    
    private func getFoodItems() {
        guard let url = Bundle.main.url(forResource: "Food", withExtension: "json") else {
            return
        }
        
        print("-- \(url) --")
        
        do {
            let data = try Data(contentsOf: url)
            items = try JSONDecoder().decode([Foods].self, from: data)
            collectionView.reloadData()
        } catch {
            print("== \(error.localizedDescription) ==")
        }
    }
    
    private func setupCollectionView() {
        view.addSubview(collectionView)
        collectionView.translatesAutoresizingMaskIntoConstraints = false
        
        
        NSLayoutConstraint.activate([
            collectionView.topAnchor.constraint(equalTo: view.topAnchor),
            collectionView.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            collectionView.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            collectionView.bottomAnchor.constraint(equalTo: view.bottomAnchor)
        ])
        
        collectionView.dataSource = self
        collectionView.delegate = self
        
        collectionView.register(FoodCollectionViewCell.self, forCellWithReuseIdentifier: "FoodCell")
        
    }
    
    @objc func basketTapped() {
        let cartViewController = CartViewController()
        navigationController?.pushViewController(cartViewController, animated: true)
        
    }
    
    
}

extension HomeViewController: UICollectionViewDataSource, UICollectionViewDelegate {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        items.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "FoodCell", for: indexPath) as! FoodCollectionViewCell
        
        let menu = items[indexPath.item]
        cell.nameLabel.text = menu.menu
        cell.showPlusButton(false)
        cell.imageView.image = UIImage(named: menu.image)
               
               return cell
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        let selectedMenu = items[indexPath.item]
        
        let vc = FoodListViewController()
        
        vc.foodTypes = selectedMenu.foodTypes
        
        navigationController?.pushViewController(vc, animated: true)
    }
    
    
    
    
}

