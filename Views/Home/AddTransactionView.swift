//
//  AddTransactionView.swift
//  BudgetApp
//
//  Created by Louis Wiltshire on 06/08/26.
//

import SwiftUI

struct AddTransactionView: View {
    var viewModel: TransactionViewModel
    @State private var type: TransactionType = .expense
    @State private var amount: String = ""
    @State private var category: String = ""
    @State private var description: String = ""
    @Environment(\.dismiss) private var dismiss
    var body: some View {
        Form {
            Picker("Type", selection: $type){
                Text("income").tag(TransactionType.income)
                Text("expense").tag(TransactionType.expense)
            }.pickerStyle(.segmented)
            TextField("Amount", text: $amount).keyboardType(.decimalPad)
            TextField("Category", text: $category)
            TextField("Description", text: $description)
            Button("Save"){
                let amountValue = Double(amount) ?? 0
                viewModel.addTransaction(type: type, amount: amountValue, category: category, description: description)
                dismiss()
            }
        }
    }
}

#Preview {
    AddTransactionView(viewModel: TransactionViewModel())
}
