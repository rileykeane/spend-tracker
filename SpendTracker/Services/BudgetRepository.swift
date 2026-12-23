//
//  BudgetRepository.swift
//  SpendTracker
//
//  Data-access seam for the budget. The view model depends on this protocol,
//  never on a concrete store, so the mock below can be swapped for a
//  SwiftData-backed implementation without touching the view model or views.
//
//  Future SwiftData version, sketched:
//
//      final class SwiftDataBudgetRepository: BudgetRepository {
//          let context: ModelContext
//          func fetchBudget() -> MonthlyBudget { /* fetch @Model rows, map to structs */ }
//          func save(_ budget: MonthlyBudget) { /* upsert @Model rows, try? context.save() */ }
//      }
//

import Foundation

protocol BudgetRepository {
    func fetchBudget() -> MonthlyBudget
    func save(_ budget: MonthlyBudget)
}

/// In-memory repository seeded with the design's numbers. Retains edits for
/// the lifetime of the session so the read + write path is exercised
/// end-to-end, exactly like a real store would.
final class MockBudgetRepository: BudgetRepository {
    private var budget: MonthlyBudget

    init() {
        budget = MonthlyBudget(
            items: [
                BudgetItem(name: "Salary", amount: 5200, category: .income),
                BudgetItem(name: "Side income", amount: 300, category: .income),
                BudgetItem(name: "Rent", amount: 1150, category: .expense),
                BudgetItem(name: "Utilities + insurance", amount: 358, category: .expense),
                BudgetItem(name: "Subscriptions", amount: 91, category: .expense),
                BudgetItem(name: "Emergency fund", amount: 250, category: .savings),
                BudgetItem(name: "Holiday fund", amount: 150, category: .savings),
            ],
            dailySpending: DailySpending(
                mode: .custom,
                fixedDaily: 80,
                weekdays: [
                    WeekdayAllowance(day: "Monday", occurrences: 4, amount: 50),
                    WeekdayAllowance(day: "Tuesday", occurrences: 4, amount: 50),
                    WeekdayAllowance(day: "Wednesday", occurrences: 5, amount: 50),
                    WeekdayAllowance(day: "Thursday", occurrences: 5, amount: 50),
                    WeekdayAllowance(day: "Friday", occurrences: 5, amount: 100),
                    WeekdayAllowance(day: "Saturday", occurrences: 4, amount: 150),
                    WeekdayAllowance(day: "Sunday", occurrences: 4, amount: 150),
                ]
            ),
            daysInMonth: 31
        )
    }

    func fetchBudget() -> MonthlyBudget { budget }

    func save(_ budget: MonthlyBudget) { self.budget = budget }
}
