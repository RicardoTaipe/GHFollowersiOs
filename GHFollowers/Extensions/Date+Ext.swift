//
//  Date+Ext.swift
//  GHFollowers
//
//  Created by Ricardo David Taipe Hidalgo on 1/4/25.
//

import Foundation

extension Date {
    func convertToMonthYearFormat() -> String {
        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = "MMM yyyy"
        return dateFormatter.string(from: self)
    }
}
