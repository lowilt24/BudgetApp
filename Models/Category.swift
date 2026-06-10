//
//  Category.swift
//  BudgetApp
//
//  Created by Louis Wiltshire on 05/28/26.
//
import Foundation

struct Category: Identifiable{
    var id : UUID = UUID()
    var name: String
    var icon: String
    var color: String
}
