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
        
        NetworkManager.shared.getUserInfo(for: username) { [weak self] result in
            guard let self = self else { return }
            switch result {
            case .success(let user):
                print(user)
            case .failure(let error):
                self.presentGFAlertOnMainThread(title: "Something went wrong", message: error.rawValue, buttonTitle: "Ok")
            }
        }
    }
 
    @objc func dismissVC() {
        dismiss(animated: true)
    }

}
