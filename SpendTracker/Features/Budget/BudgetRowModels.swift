//
//  BudgetRowModels.swift
//  SpendTracker
//
//  Small display DTOs the BudgetViewModel produces for the views — domain
//  amounts already formatted and toned, so the views stay presentation-only.
//

import Foundation

/// A row in a budget section (Income / Expenses / Savings).
struct AmountRow: Identifiable {
    let id: UUID
    let name: String
    let amount: String
    let tone: LineTone
}

/// A row in the "Left at end of month" breakdown sheet.
struct BreakdownRow: Identifiable {
    let id = UUID()
    let label: String
    let amount: String
    var tone: LineTone = .secondary
    var isTotal: Bool = false
}
