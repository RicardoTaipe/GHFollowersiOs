//
//  GFItemInfoView.swift
//  GHFollowers
//
//  Created by Ricardo David Taipe Hidalgo on 27/3/25.
//

import UIKit

enum ItemInfoType {
    case repos, gists, followers, following
}

class GFItemInfoView: UIView {
    let symBolImageView = UIImageView()
    let titleLabel = GFTitleLabel(textAlignment: .left, fontSize: 14)
    let countLabel = GFTitleLabel(textAlignment: .center, fontSize: 14)

    override init(frame: CGRect) {
        super.init(frame: frame)
        configure()
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    private func configure() {
        addSubview(symBolImageView)
        addSubview(titleLabel)
        addSubview(countLabel)

        symBolImageView.translatesAutoresizingMaskIntoConstraints = false
        symBolImageView.contentMode = .scaleAspectFill
        symBolImageView.tintColor = .label

        NSLayoutConstraint.activate([
            symBolImageView.topAnchor.constraint(equalTo: self.topAnchor),
            symBolImageView.leadingAnchor.constraint(
                equalTo: self.leadingAnchor),
            symBolImageView.widthAnchor.constraint(equalToConstant: 20),
            symBolImageView.heightAnchor.constraint(equalToConstant: 20),

            titleLabel.centerYAnchor.constraint(
                equalTo: symBolImageView.centerYAnchor),
            titleLabel.leadingAnchor.constraint(
                equalTo: symBolImageView.trailingAnchor, constant: 12),
            titleLabel.trailingAnchor.constraint(equalTo: self.trailingAnchor),
            titleLabel.heightAnchor.constraint(equalToConstant: 18),

            countLabel.topAnchor.constraint(
                equalTo: symBolImageView.bottomAnchor, constant: 4),
            countLabel.leadingAnchor.constraint(equalTo: self.leadingAnchor),
            countLabel.trailingAnchor.constraint(equalTo: self.trailingAnchor),
            countLabel.heightAnchor.constraint(equalToConstant: 18),
        ])
    }
    
    func set(itemInfoType: ItemInfoType, withCount count: Int){
        switch itemInfoType {
        case .gists:
            symBolImageView.image = UIImage(systemName: SFSymbols.gists)
            titleLabel.text = "Public Gists"
            break
        case .repos:
            symBolImageView.image = UIImage(systemName: SFSymbols.repos)
            titleLabel.text = "Public Repos"
            break
        case .followers:
            symBolImageView.image = UIImage(systemName: SFSymbols.followers)
            titleLabel.text = "Followers"
            break
        case .following:
            symBolImageView.image = UIImage(systemName: SFSymbols.following)
            titleLabel.text = "Following"
            break
        }
        countLabel.text = String(count)
    }

}
