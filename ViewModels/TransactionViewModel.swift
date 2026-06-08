//
//  TransactionViewModel.swift
//  BudgetApp
//
//  Created by Louis Wiltshire on 06/08/26.
//

import Foundation

@Observable
class TransactionViewModel {
    var transactions: [Transaction] = []
    
    func addTransaction(type: TransactionType, amount: Double, category: String, description: String) {
        let newTransaction = Transaction(type: type, amount: amount, category: category, description: description)
        transactions.append(newTransaction)
    }
    
    func deleteTransaction(at index: Int) {
        transactions.remove(at: index)
    }
    
    var totalExpenses: Double {
        let expenses = transactions.filter{ transaction in
            transaction.type == .expense
        }
        let total = expenses.reduce(0){
            total, transaction in total + transaction.amount
        }
        
        return total
    }
    
    var totalIncome: Double {
        let income = transactions.filter{ transaction in
            transaction.type == .income
        }
        let total = income.reduce(0){
            total, transaction in total + transaction.amount
        }
        
        return total
    }
    
    var balance: Double {
        return totalIncome - totalExpenses
    }
}
