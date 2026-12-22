//
//  Date+Ext.swift
//  Step Tracker
//
//  Created by Szpileczka on 12/22/26.
//

import Foundation

extension Date {
    var weekdayInt: Int {
        Calendar.current.component(.weekday, from: self)
    }

    var weekdayTitle: String {
        formatted(.dateTime.weekday(.wide))
    }

    var accessibilityDate: String {
        formatted(.dateTime.month(.wide).day())
    }
}
