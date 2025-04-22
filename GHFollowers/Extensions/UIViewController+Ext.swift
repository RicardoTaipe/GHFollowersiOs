//
//  UIViewController+Ext.swift
//  GHFollowers
//
//  Created by Ricardo David Taipe Hidalgo on 14/3/25.
//

import SafariServices
import UIKit

extension UIViewController {

    func presentGFAlert(
        title: String, message: String, buttonTitle: String
    ) {
        let alertVC = GFAlertVC(
            title: title, message: message, buttonTitle: buttonTitle)
        alertVC.modalTransitionStyle = .crossDissolve
        alertVC.modalPresentationStyle = .overFullScreen
        present(alertVC, animated: true)
    }

    func presentDefaultError() {
        let alertVC = GFAlertVC(
            title: "Something went wrong",
            message:
                "We were unable to complete your request. Please try again later.",
            buttonTitle: "Ok")
        alertVC.modalTransitionStyle = .crossDissolve
        alertVC.modalPresentationStyle = .overFullScreen
        present(alertVC, animated: true)
    }

    func presentSafariVc(with url: URL) {
        let safariVC = SFSafariViewController(url: url)
        safariVC.preferredBarTintColor = .systemGreen
        present(safariVC, animated: true)
    }
}
