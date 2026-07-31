//
//  CartCollectionViewCell.swift
//  FoodOrder
//
//  Created by Ferid Suleymanzade on 24.07.26.
//


import UIKit

class CartCollectionViewCell: UICollectionViewCell {
    
    var onPlusTapped: (() -> Void)?
    var onMinusTapped: (() -> Void)?
    
    let imageView: UIImageView = {
        let imageView = UIImageView()
        
        imageView.translatesAutoresizingMaskIntoConstraints = false
        imageView.contentMode = .scaleAspectFill
        imageView.clipsToBounds = true
        imageView.layer.cornerRadius = 12
        
        return imageView
    }()
    
    let nameLabel: UILabel = {
        let label = UILabel()
        
        label.translatesAutoresizingMaskIntoConstraints = false
        label.font = .boldSystemFont(ofSize: 17)
        label.textColor = .label
        
        return label
    }()
    
    let priceLabel: UILabel = {
        let label = UILabel()
        
        label.translatesAutoresizingMaskIntoConstraints = false
        label.font = .systemFont(ofSize: 15)
        label.textColor = .secondaryLabel
        
        return label
    }()
    
    let minusButton: UIButton = {
        let button = UIButton(type: .system)
        
        button.translatesAutoresizingMaskIntoConstraints = false
        button.setTitle("-", for: .normal)
        button.titleLabel?.font = .boldSystemFont(ofSize: 20)
        
        return button
    }()
    
    
    
    let plusButton: UIButton = {
        let button = UIButton(type: .system)
        
        button.translatesAutoresizingMaskIntoConstraints = false
        button.setTitle("+", for: .normal)
        button.titleLabel?.font = .boldSystemFont(ofSize: 20)
        
        return button
    }()
    
    let quantityLabel: UILabel = {
        let label = UILabel()
        
        label.translatesAutoresizingMaskIntoConstraints = false
        label.text = "1"
        label.textAlignment = .center
        label.font = .boldSystemFont(ofSize: 16)
        
        return label
    }()
    
    @objc private func plusButtonTapped() {
        onPlusTapped?()
    }
    
    @objc private func minusButtonTapped() {
        onMinusTapped?()
    }
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        
        setupUI()
        
        plusButton.addTarget(
                self,
                action: #selector(plusButtonTapped),
                for: .touchUpInside
            )
            
            minusButton.addTarget(
                self,
                action: #selector(minusButtonTapped),
                for: .touchUpInside
            )
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    private func setupUI() {
        contentView.backgroundColor = .systemGreen
        contentView.layer.cornerRadius = 16
        
        
        contentView.addSubview(imageView)
        contentView.addSubview(nameLabel)
        contentView.addSubview(priceLabel)
        contentView.addSubview(minusButton)
        contentView.addSubview(quantityLabel)
        contentView.addSubview(plusButton)

        
        NSLayoutConstraint.activate([
                   
                   // Image
                   imageView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 10),
                   imageView.centerYAnchor.constraint(equalTo: contentView.centerYAnchor),
                   imageView.widthAnchor.constraint(equalToConstant: 80),
                   imageView.heightAnchor.constraint(equalToConstant: 80),
                   
                   // Name
                   nameLabel.leadingAnchor.constraint(equalTo: imageView.trailingAnchor, constant: 15),
                   nameLabel.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 20),
                   
                   // Price
                   priceLabel.leadingAnchor.constraint(equalTo: nameLabel.leadingAnchor),
                   priceLabel.topAnchor.constraint(equalTo: nameLabel.bottomAnchor, constant: 8),
                   
                   // Plus Button
                   plusButton.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -15),
                   plusButton.centerYAnchor.constraint(equalTo: contentView.centerYAnchor),
                   
                   // Quantity
                   quantityLabel.trailingAnchor.constraint(equalTo: plusButton.leadingAnchor, constant: -10),
                   quantityLabel.centerYAnchor.constraint(equalTo: plusButton.centerYAnchor),
                   quantityLabel.widthAnchor.constraint(equalToConstant: 25),
                   
                   // Minus Button
                   minusButton.trailingAnchor.constraint(equalTo: quantityLabel.leadingAnchor, constant: -10),
                   minusButton.centerYAnchor.constraint(equalTo: quantityLabel.centerYAnchor)
               ])
    }
}
