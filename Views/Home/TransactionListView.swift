//
//  TransactionListView.swift
//  BudgetApp
//
//  Created by Louis Wiltshire on 06/08/26.
//

import SwiftUI

struct TransactionListView: View {
    var viewModel: TransactionViewModel
    @State private var showingAddSheet = false
    var body: some View {
        
        NavigationStack{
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
            }.toolbar {
                Button{
                    showingAddSheet = true
                } label: {
                    Image(systemName: "plus")
                }
            }.sheet(isPresented: $showingAddSheet){
                AddTransactionView(viewModel: viewModel)
            }
        }
    }
}

#Preview {
    
    
    var viewModel = TransactionViewModel()
    viewModel.addTransaction(type: .expense, amount: 32.22, category: "food", description: "mcdonalds")
    return TransactionListView(viewModel: viewModel)
}
