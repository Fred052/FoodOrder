//
//  FoodCollectionViewCell.swift
//  FoodOrder
//
//  Created by Ferid Suleymanzade on 21.07.26.
//

import UIKit

class FoodCollectionViewCell: UICollectionViewCell {
    
    var onPlusButtonTapped: (() -> Void)?
    
     let imageView: UIImageView = {
        let imageView = UIImageView()
        imageView.contentMode = .scaleAspectFill
        imageView.clipsToBounds = true
        imageView.layer.cornerRadius = 8
         imageView.isUserInteractionEnabled = true
        imageView.translatesAutoresizingMaskIntoConstraints = false
        return imageView
    }()
    
    let nameLabel: UILabel = {
        let label = UILabel()
        label.font = .boldSystemFont(ofSize: 20)
        label.textAlignment = .center
        label.textColor = .white
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    let priceLabel: UILabel = {
        let label = UILabel()
        label.font = .boldSystemFont(ofSize: 16)
        label.textAlignment = .center
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    private let overlayView: UIView = {
        let view = UIView()
        view.translatesAutoresizingMaskIntoConstraints = false
        view.backgroundColor = UIColor.black.withAlphaComponent(0.25)
        view.isUserInteractionEnabled = false
        return view
    }()
    
    private let plusButton: UIButton = {
        let button = UIButton(type: .system)
        
        let image = UIImage(systemName: "plus.circle", withConfiguration: UIImage.SymbolConfiguration(pointSize: 18, weight: .bold))
        button.setImage(image, for: .normal)
        button.tintColor = .white
        button.translatesAutoresizingMaskIntoConstraints = false
        
        return button
        
    }()
    
    func showPlusButton(_ show: Bool) {
        plusButton.isHidden = !show
    }
    
    
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        
        setupUI()
        
        plusButton.addTarget(self, action: #selector(plusButtonAction), for: .touchUpInside)
    }
    
    @objc private func plusButtonAction() {
        print("PLUS BUTTON TIKLANDI")
        onPlusButtonTapped?()
    }
    
    required init?(coder: NSCoder) {
        fatalError("Init(coder:) has not been implemented")
    }
    
    private func setupUI() {
        
        contentView.addSubview(imageView)

        imageView.addSubview(overlayView)
        imageView.addSubview(nameLabel)
        imageView.addSubview(plusButton)

        contentView.addSubview(priceLabel)

        imageView.bringSubviewToFront(plusButton)
        
        
        NSLayoutConstraint.activate([
            imageView.topAnchor.constraint(equalTo: contentView.topAnchor),
            imageView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor),
            imageView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor),
            imageView.heightAnchor.constraint(equalToConstant: 140),
            
            overlayView.topAnchor.constraint(equalTo: imageView.topAnchor),
            overlayView.leadingAnchor.constraint(equalTo: imageView.leadingAnchor),
            overlayView.trailingAnchor.constraint(equalTo: imageView.trailingAnchor),
            overlayView.bottomAnchor.constraint(equalTo: imageView.bottomAnchor),
            
            nameLabel.centerXAnchor.constraint(equalTo: imageView.centerXAnchor),
            nameLabel.bottomAnchor.constraint(equalTo: imageView.bottomAnchor, constant: -15),
            
            priceLabel.topAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -10),
            priceLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor),
            priceLabel.trailingAnchor.constraint(equalTo: contentView.trailingAnchor),
            
            plusButton.topAnchor.constraint(equalTo: imageView.topAnchor, constant: 10),
            plusButton.trailingAnchor.constraint(equalTo: imageView.trailingAnchor, constant: -10),
            plusButton.widthAnchor.constraint(equalToConstant: 40),
            plusButton.heightAnchor.constraint(equalToConstant: 40)
            
        ])
    }
}
