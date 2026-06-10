//
//  TransactionListView.swift
//  BudgetApp
//
//  Created by Louis Wiltshire on 06/08/26.
//

import SwiftUI

struct TransactionListView: View {
    var viewModel: TransactionViewModel
    var body: some View {
        VStack {
            VStack{
                Text("Balance")
                Text(viewModel.balance, format: .currency(code: "USD")).font(.largeTitle).bold()
            }
            List {
                ForEach(viewModel.transactions) { transaction in
                    HStack {
                        Text(transaction.type == .expense ? "Expense" : "Income")
                        Text(transaction.description)
                        Text(transaction.amount, format: .currency(code: "USD"))
                    }
                }
            }
        }
        List {
            ForEach(viewModel.transactions) { transaction in
                HStack {
                    Text(transaction.type == .expense ? "Expense" : "Income")
                    Text(transaction.description)
                    Text(transaction.amount, format: .currency(code: "USD"))
                }
            }
        }
        
        
    }
}

#Preview {
    
    
    var viewModel = TransactionViewModel()
    viewModel.addTransaction(type: .expense, amount: 32.22, category: "food", description: "mcdonalds")
    return TransactionListView(viewModel: viewModel)
}
