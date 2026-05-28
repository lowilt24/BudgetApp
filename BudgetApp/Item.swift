//
//  Item.swift
//  BudgetApp
//
//  Created by Louis Wiltshire on 05/28/26.
//

import Foundation
import SwiftData

@Model
final class Item {
    var timestamp: Date
    
    init(timestamp: Date) {
        self.timestamp = timestamp
    }
}
