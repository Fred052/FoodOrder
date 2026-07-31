//
//  CartViewController.swift
//  FoodOrder
//
//  Created by Ferid Suleymanzade on 24.07.26.
//

import UIKit

class CartViewController: UIViewController {
    
    private let summaryView: UIView = {
        let view = UIView()
        view.translatesAutoresizingMaskIntoConstraints = false
        view.backgroundColor = .white
        return view
    }()
    
    private let subtotalTitleLabel: UILabel = {
        let label = UILabel()
        label.text = "Cəm"
        label.font = .systemFont(ofSize: 16)
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    private let subtotalLabel: UILabel = {
        let label = UILabel()
        label.text = "25$"
        label.font = .systemFont(ofSize: 16)
        label.textAlignment = .right
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    private let deliveryTitleLabel: UILabel = {
        let label = UILabel()
        label.text = "Çatdırılma"
        label.font = .systemFont(ofSize: 16)
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    private let deliveryLabel: UILabel = {
        let label = UILabel()
        label.text = "3$"
        label.font = .boldSystemFont(ofSize: 16)
        label.textAlignment = .right
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    private let totalTitleLabel: UILabel = {
        let label = UILabel()
        label.text = "Toplam"
        label.font = .systemFont(ofSize: 16)
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    private let totalLabel: UILabel = {
        let label = UILabel()
        label.text = "28$"
        label.font = .boldSystemFont(ofSize: 16)
        label.textAlignment = .right
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    private let completeOrderButton: UIButton = {
        let button = UIButton()
        button.setTitle("Sifarişi tamamlayın.", for: .normal)
        button.titleLabel?.font = .boldSystemFont(ofSize: 18)
        button.setTitleColor(.white, for: .normal)
        button.backgroundColor = .systemBlue
        button.layer.cornerRadius = 12
        button.translatesAutoresizingMaskIntoConstraints = false
        return button
    }()
    
    
    
    private let collectionView: UICollectionView = {
        let layout = UICollectionViewFlowLayout()
        
        layout.scrollDirection = .vertical
        layout.itemSize = CGSize(width: UIScreen.main.bounds.width - 30, height: 110)
        layout.minimumLineSpacing = 15
        
        let collectionView = UICollectionView(frame: .zero, collectionViewLayout: layout)
        
        collectionView.translatesAutoresizingMaskIntoConstraints = false
        collectionView.backgroundColor = .systemBackground
        
        return collectionView
    }()
    
    
    private func updateTotalPrice() {

        let subtotal = CartManagar.shared.totalPrice
        let deliveryFee = 3.00
        
        let total = subtotal + deliveryFee
        
        subtotalLabel.text = "\(subtotal)$"
        deliveryLabel.text = "\(deliveryFee)$"
        totalLabel.text = "\(total)$"
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        
        view.backgroundColor = .systemBackground
        title = "Sebetim"
        
        setupUI()
        
        collectionView.dataSource = self
        
        
    }
    
    
    private func setupUI() {
        view.addSubview(collectionView)
        view.addSubview(summaryView)
        
        summaryView.addSubview(subtotalTitleLabel)
        summaryView.addSubview(subtotalLabel)
        
        summaryView.addSubview(deliveryTitleLabel)
        summaryView.addSubview(deliveryLabel)
        
        summaryView.addSubview(totalTitleLabel)
        summaryView.addSubview(totalLabel)
        
        summaryView.addSubview(completeOrderButton)
        
        collectionView.register(CartCollectionViewCell.self, forCellWithReuseIdentifier: "CartCell")
        
        NSLayoutConstraint.activate([
            collectionView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            collectionView.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 15),
            collectionView.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -15),
            collectionView.bottomAnchor.constraint(equalTo: summaryView.topAnchor),
            
            //SummaryView
            
            summaryView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            summaryView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            summaryView.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            summaryView.heightAnchor.constraint(equalToConstant: 200),
            
            //Subtotal
            
            subtotalTitleLabel.topAnchor.constraint(equalTo: summaryView.topAnchor, constant: 15),
            subtotalTitleLabel.leadingAnchor.constraint(equalTo: summaryView.leadingAnchor, constant: 20),
            subtotalLabel.topAnchor.constraint(equalTo: subtotalTitleLabel.topAnchor),
            subtotalLabel.trailingAnchor.constraint(equalTo: summaryView.trailingAnchor, constant: -15),
            
            //Delivery
            deliveryTitleLabel.topAnchor.constraint(equalTo: subtotalTitleLabel.bottomAnchor, constant: 10),
            deliveryTitleLabel.leadingAnchor.constraint(equalTo: subtotalTitleLabel.leadingAnchor),
            deliveryLabel.topAnchor.constraint(equalTo: deliveryTitleLabel.topAnchor),
            deliveryLabel.trailingAnchor.constraint(equalTo: summaryView.trailingAnchor, constant: -15),
            
            //Total
            totalTitleLabel.topAnchor.constraint(equalTo: deliveryTitleLabel.bottomAnchor, constant: 15),
            totalTitleLabel.leadingAnchor.constraint(equalTo: subtotalTitleLabel.leadingAnchor),
            totalLabel.topAnchor.constraint(equalTo: totalTitleLabel.topAnchor),
            totalLabel.trailingAnchor.constraint(equalTo: summaryView.trailingAnchor, constant: -15),
            
            //Button
            completeOrderButton.leadingAnchor.constraint(equalTo: summaryView.leadingAnchor, constant: 20),
            completeOrderButton.trailingAnchor.constraint(equalTo: summaryView.trailingAnchor, constant: -20),
            completeOrderButton.bottomAnchor.constraint(equalTo: summaryView.bottomAnchor, constant: -25),
            completeOrderButton.heightAnchor.constraint(equalToConstant: 50)
        ])
    }
}

extension CartViewController: UICollectionViewDataSource {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return CartManagar.shared.items.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "CartCell", for: indexPath) as! CartCollectionViewCell
        
        let item = CartManagar.shared.items[indexPath.item]
        
        let food = item.food
        
        cell.nameLabel.text = food.name
        let totalPrice = Double(food.price) * Double(item.quantity)
        cell.priceLabel.text = "\(totalPrice)"
        cell.quantityLabel.text = "\(item.quantity)"
        cell.imageView.image = UIImage(named: food.image)
        
        
        cell.onPlusTapped = { [weak self] in
            
            CartManagar.shared.increaseQuantity(at: indexPath.item)
            self?.collectionView.reloadData()
            self?.updateTotalPrice()
            
        }
        
        cell.onMinusTapped = { [weak self] in
            CartManagar.shared.decreaseQuantity(at: indexPath.item)
            self?.collectionView.reloadData()
            self?.updateTotalPrice()
        }
        return cell
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        
        collectionView.reloadData()
        updateTotalPrice()
        
    }
    
    
}

extension CartViewController {
    func collectionView(_ collectionView: UICollectionView, trailingSwipeActionsConfigurationForItemaAt indexPath: IndexPath) -> UISwipeActionsConfiguration? {
        let deleteAction = UIContextualAction(style: .destructive, title: nil) {[weak self] _, _, completion in
            
            CartManagar.shared.removeItem(at: indexPath.item)
            self?.collectionView.deleteItems(at: [indexPath])
            self?.updateTotalPrice()
            
            completion(true)
        }
        
        deleteAction.image = UIImage(systemName: "trash")
        
        let configuration = UISwipeActionsConfiguration(actions: [deleteAction])
        return configuration    
    
    }
}
