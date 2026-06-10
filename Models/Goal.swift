//
//  Goal.swift
//  BudgetApp
//
//  Created by Louis Wiltshire on 05/28/26.
//
import Foundation

struct Goal: Identifiable {
    var id: UUID = UUID()
    var name: String
    var target: Double
    var progress: Double
    var deadline: Date?
    var isCompleted: Bool { progress >= target }
}
