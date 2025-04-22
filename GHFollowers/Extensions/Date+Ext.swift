//
//  Date+Ext.swift
//  GHFollowers
//
//  Created by Ricardo David Taipe Hidalgo on 1/4/25.
//

import Foundation

extension Date {
    func convertToMonthYearFormat() -> String {
        return formatted(.dateTime.month().year())
    }
}
