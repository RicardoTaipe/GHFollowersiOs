//
//  UIHelper.swift
//  GHFollowers
//
//  Created by Ricardo David Taipe Hidalgo on 20/3/25.
//

import UIKit 

struct UIHelper {

    static func createThreeColumnFlowLayout(in view:UIView) -> UICollectionViewFlowLayout {
        let width = view.bounds.width
        let padding: CGFloat = 12
        let minimmItemSpacing: CGFloat = 10
        let availableWith = width - (padding * 2) - (minimmItemSpacing * 2)
        let itemwidth = availableWith / 3

        let flowLayout = UICollectionViewFlowLayout()
        flowLayout.sectionInset = UIEdgeInsets(
            top: padding, left: padding, bottom: padding, right: padding)
        flowLayout.itemSize = CGSize(width: itemwidth, height: itemwidth + 40)
        return flowLayout
    }
}
