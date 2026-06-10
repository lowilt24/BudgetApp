//
//  Budget.swift
//  BudgetApp
//
//  Created by Louis Wiltshire on 05/28/26.
//
import Foundation

struct Budget: Identifiable{
    var id: UUID = UUID()
    var month: Date
    var limit: Double
    var spent: Double
    var remaining: Double {
        return limit - spent
    }
    var category: String
}
