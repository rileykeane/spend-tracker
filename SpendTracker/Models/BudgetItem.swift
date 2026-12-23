//
//  BudgetItem.swift
//  SpendTracker
//
//  Domain model for a single budget line item. Value type for now; designed
//  to map 1:1 onto a SwiftData `@Model` class later (same properties).
//

import Foundation

enum BudgetCategory: String, CaseIterable, Codable {
    case income
    case expense
    case savings
}

/// A budget line item such as "Salary" or "Rent". `amount` is a positive
/// magnitude — the +/− sign shown in the UI is derived from `category`.
struct BudgetItem: Identifiable, Hashable {
    var id: UUID = UUID()
    var name: String
    var amount: Int
    var category: BudgetCategory
}
