//
//  GFAlertContainerView.swift
//  GHFollowers
//
//  Created by Ricardo David Taipe Hidalgo on 8/4/25.
//

import UIKit

class GFAlertContainerView: UIView {
    override init(frame: CGRect) {
        super.init(frame: frame)
        configure()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    private func configure() {
       backgroundColor = .systemBackground
       layer.borderColor = UIColor.white.cgColor
       layer.borderWidth = 2
       layer.cornerRadius = 16
       translatesAutoresizingMaskIntoConstraints = false
    }
}
