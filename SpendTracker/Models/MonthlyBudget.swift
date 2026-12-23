//
//  MonthlyBudget.swift
//  SpendTracker
//
//  Aggregate the Budget screen works with for a given month. This is the
//  unit the repository loads and saves.
//

import Foundation

struct MonthlyBudget {
    var items: [BudgetItem]
    var dailySpending: DailySpending
    var daysInMonth: Int
}
