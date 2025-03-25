//
//  UserInfoVC.swift
//  GHFollowers
//
//  Created by Ricardo David Taipe Hidalgo on 25/3/25.
//

import UIKit

class UserInfoVC: UIViewController {
    var username: String!

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemBackground
        let doneBUtton = UIBarButtonItem(
            barButtonSystemItem: .done, target: self,
            action: #selector(dismissVC))
        navigationItem.rightBarButtonItem = doneBUtton
        print(username!)
    }
 
    @objc func dismissVC() {
        dismiss(animated: true)
    }

}
