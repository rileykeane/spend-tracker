//
//  DailySpending.swift
//  SpendTracker
//
//  Domain models for the "Daily Spending" part of a budget.
//

import Foundation

enum DailyMode: String, CaseIterable, Identifiable, Codable {
    case fixed
    case custom

    var id: Self { self }
    var title: String { self == .fixed ? "Fixed daily" : "Custom" }
}

/// Spending allowance for one weekday. `occurrences` = how many of this
/// weekday fall within the month.
struct WeekdayAllowance: Identifiable, Hashable {
    var id: UUID = UUID()
    var day: String
    var occurrences: Int
    var amount: Int
}

/// How much the user plans to spend day-to-day, either a flat daily figure
/// or a per-weekday breakdown.
struct DailySpending: Hashable {
    var mode: DailyMode
    var fixedDaily: Int
    var weekdays: [WeekdayAllowance]
}
