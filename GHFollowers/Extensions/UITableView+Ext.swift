//
//  UITableView+Ext.swift
//  GHFollowers
//
//  Created by Ricardo David Taipe Hidalgo on 15/4/25.
//

import UIKit

extension UITableView {
    func reloadDataOnMaintThread(){
        DispatchQueue.main.async {
            self.reloadData()
        }
    }
    
    func removeExcessCells() {
        tableFooterView = UIView(frame: .zero)
    }
}
