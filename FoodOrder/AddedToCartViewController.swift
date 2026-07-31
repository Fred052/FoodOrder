//
//  AddedToCartViewController.swift
//  FoodOrder
//
//  Created by Ferid Suleymanzade on 25.07.26.
//

import UIKit
import Lottie

class AddedToCartViewController: UIViewController {
    
    private let containerView: UIView = {
       let view = UIView()
        view.backgroundColor = .white
        view.layer.cornerRadius = 20
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }()
    
    private var animationView: LottieAnimationView = {
        let animationView = LottieAnimationView(name: "OrderCompleted")
        animationView.loopMode = .loop
        animationView.contentMode = .scaleAspectFit
        animationView.translatesAutoresizingMaskIntoConstraints = false
        return animationView
    }()
    
    private let messageLabel: UILabel = {
        let label = UILabel()
        label.text = "Sifarişiniz səbətə əlavə olundu"
        label.font = .boldSystemFont(ofSize: 16)
        label.textAlignment = .center
        label.numberOfLines = 0
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    private let okButton: UIButton = {
        let button = UIButton()
        button.setTitle("Oldu", for: .normal)
        button.titleLabel?.font = .boldSystemFont(ofSize: 18)
        button.backgroundColor = .systemBlue
        button.setTitleColor(.white, for: .normal)
        button.layer.cornerRadius = 10
        button.translatesAutoresizingMaskIntoConstraints = false
        return button
    }()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        setupUI()
        
        okButton.addTarget(
            self,
            action: #selector(okButtonTapped),
            for: .touchUpInside
        )
        
        animationView.play()
        
    }
    
    
    private func setupUI() {
        
        view.backgroundColor = UIColor.black.withAlphaComponent(0.4)
        
        view.addSubview(containerView)
        containerView.addSubview(animationView)
        containerView.addSubview(messageLabel)
        containerView.addSubview(okButton)
        
        
        NSLayoutConstraint.activate([
            
            //Container
            containerView.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            containerView.centerYAnchor.constraint(equalTo: view.centerYAnchor),
            containerView.widthAnchor.constraint(equalToConstant: 280),
            containerView.heightAnchor.constraint(equalToConstant: 280),
            
            //animationView
            animationView.topAnchor.constraint(equalTo: containerView.topAnchor, constant: 15),
            animationView.centerXAnchor.constraint(equalTo: containerView.centerXAnchor),
            animationView.heightAnchor.constraint(equalToConstant: 130),
            animationView.widthAnchor.constraint(equalToConstant: 130),
            
            //messageLabel
            messageLabel.topAnchor.constraint(equalTo: animationView.bottomAnchor, constant: 5),
            messageLabel.leadingAnchor.constraint(equalTo: containerView.leadingAnchor, constant: 20),
            messageLabel.trailingAnchor.constraint(equalTo: containerView.trailingAnchor, constant: -20),
            
            //okButton
            okButton.topAnchor.constraint(equalTo: messageLabel.bottomAnchor, constant: 15),
            okButton.leadingAnchor.constraint(equalTo: containerView.leadingAnchor, constant: 20),
            okButton.trailingAnchor.constraint(equalTo: containerView.trailingAnchor, constant: -20),
            okButton.bottomAnchor.constraint(equalTo: containerView.bottomAnchor, constant: -20),
            okButton.heightAnchor.constraint(equalToConstant: 40)
        ])
    }
    
    @objc private func okButtonTapped() {
        dismiss(animated: true)
    }
    
}
