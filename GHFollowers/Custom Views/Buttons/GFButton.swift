//
//  GFButton.swift
//  GHFollowers
//
//  Created by Ricardo David Taipe Hidalgo on 13/3/25.
//

import UIKit

class GFButton: UIButton {
    override init(frame: CGRect) {
        super.init(frame: frame)
        configure()
    }

    convenience init(color: UIColor, title: String, systemImageName: String) {
        self.init(frame: .zero)
        set(color: color, title: title, systemImageName: systemImageName)
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    private func configure() {
        configuration = .tinted()
        configuration?.cornerStyle = .medium
        // set to false to use autolayout
        translatesAutoresizingMaskIntoConstraints = false
    }

    func set(color: UIColor, title: String, systemImageName: String) {
        configuration?.baseBackgroundColor = color
        configuration?.baseForegroundColor = color
        configuration?.title = title

        configuration?.image = UIImage(systemName: systemImageName)
        configuration?.imagePadding = 6
        // leading is default
        configuration?.imagePlacement = .leading
    }

}

#Preview {
    GFButton(color: .systemBlue, title: "Preview", systemImageName: "plus")
}
