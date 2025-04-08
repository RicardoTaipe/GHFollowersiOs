//
//  UIViewController+Ext.swift
//  GHFollowers
//
//  Created by Ricardo David Taipe Hidalgo on 14/3/25.
//

import UIKit
import SafariServices

extension UIViewController {
    
    func presentGFAlertOnMainThread(
        title: String, message: String, buttonTitle: String
    ) {
        DispatchQueue.main.async {
            let alertVC = GFAlertVC(
                title: title, message: message, buttonTitle: buttonTitle)
            alertVC.modalTransitionStyle = .crossDissolve
            alertVC.modalPresentationStyle = .overFullScreen
            self.present(alertVC, animated: true)
        }
    }
    
    func presentSafariVc(with url: URL){
        let safariVC = SFSafariViewController(url: url)
        safariVC.preferredBarTintColor = .systemGreen
        present(safariVC, animated: true)
    }
}
