//
//  Transaction.swift
//  BudgetApp
//
//  Created by Louis Wiltshire on 05/28/26.
//
import Foundation

enum TransactionType {
    case income
    case expense
}

struct Transaction: Identifiable {
    var id: UUID = UUID()
    var type: TransactionType
    var amount: Double
    var category: String
    var description: String
    var date: Date = Date()
}
