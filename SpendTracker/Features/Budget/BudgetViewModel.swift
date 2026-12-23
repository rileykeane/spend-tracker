//
//  BudgetViewModel.swift
//  SpendTracker
//
//  View model for the Budget screen. Loads a MonthlyBudget from an injected
//  BudgetRepository (mock today, SwiftData later), derives all totals, and
//  exposes display-ready rows/labels plus the editable daily-spending state.
//  The views hold no business logic.
//

import SwiftUI
import Observation

@Observable
final class BudgetViewModel {
    private let repository: BudgetRepository
    private var budget: MonthlyBudget

    var monthOffset = 0

    init(repository: BudgetRepository = MockBudgetRepository()) {
        self.repository = repository
        self.budget = repository.fetchBudget()
    }

    // MARK: - Editable daily spending (bindable pass-throughs to the model)

    var dailyMode: DailyMode {
        get { budget.dailySpending.mode }
        set { budget.dailySpending.mode = newValue }
    }
    var fixedDaily: Int {
        get { budget.dailySpending.fixedDaily }
        set { budget.dailySpending.fixedDaily = newValue }
    }
    var weekdays: [WeekdayAllowance] {
        get { budget.dailySpending.weekdays }
        set { budget.dailySpending.weekdays = newValue }
    }

    /// Persist the current budget. No-op-ish against the mock; becomes a real
    /// `context.save()` once a SwiftData repository is injected.
    func save() { repository.save(budget) }

    // MARK: - Section rows (display)

    var incomeRows: [AmountRow] { rows(for: .income) }
    var expenseRows: [AmountRow] { rows(for: .expense) }
    var savingsRows: [AmountRow] { rows(for: .savings) }

    private func rows(for category: BudgetCategory) -> [AmountRow] {
        budget.items
            .filter { $0.category == category }
            .map { item in
                AmountRow(
                    id: item.id,
                    name: item.name,
                    amount: signPrefix(for: category) + Self.money(item.amount),
                    tone: tone(for: category)
                )
            }
    }

    private func signPrefix(for category: BudgetCategory) -> String {
        category == .income ? "+" : "−"
    }

    private func tone(for category: BudgetCategory) -> LineTone {
        switch category {
        case .income:  return .green
        case .expense: return .primary
        case .savings: return .blue
        }
    }

    // MARK: - Totals

    var incomeTotal: Int { total(.income) }
    var expensesTotal: Int { total(.expense) }
    var savingsTotal: Int { total(.savings) }

    private func total(_ category: BudgetCategory) -> Int {
        budget.items.filter { $0.category == category }.reduce(0) { $0 + $1.amount }
    }

    var customMonthly: Int { weekdays.reduce(0) { $0 + $1.amount * $1.occurrences } }
    var customWeekly: Int { weekdays.reduce(0) { $0 + $1.amount } }
    var fixedMonthly: Int { fixedDaily * budget.daysInMonth }
    var fixedWeekly: Int { fixedDaily * 7 }
    var dailyTotal: Int { dailyMode == .fixed ? fixedMonthly : customMonthly }
    var leftAtEnd: Int { incomeTotal - expensesTotal - savingsTotal - dailyTotal }

    // MARK: - Formatted labels

    static func money(_ n: Int) -> String { "$" + abs(n).formatted(.number) }
    private func signed(_ n: Int) -> String { (n < 0 ? "−" : "") + Self.money(n) }

    var leftLabel: String { signed(leftAtEnd) }
    var dailyTotalLabel: String { Self.money(dailyTotal) }
    var dailySubtitle: String {
        dailyMode == .fixed
            ? "\(Self.money(fixedDaily)) / day · \(Self.money(fixedWeekly)) / week"
            : "Custom daily · \(Self.money(customWeekly)) / week"
    }
    var customProjectedLabel: String { Self.money(customMonthly) }
    var fixedProjectedSubtitle: String {
        "≈ \(Self.money(fixedMonthly)) this month · \(Self.money(fixedDaily)) / day · \(Self.money(fixedWeekly)) / week"
    }

    let breakdownExplainer = "Your income minus everything planned for the month — bills, savings and everyday spend. What's left is your projected end-of-month balance."

    var breakdown: [BreakdownRow] {
        [
            BreakdownRow(label: "Income", amount: "+" + Self.money(incomeTotal), tone: .green),
            BreakdownRow(label: "Bills", amount: "−" + Self.money(expensesTotal)),
            BreakdownRow(label: "Savings", amount: "−" + Self.money(savingsTotal)),
            BreakdownRow(label: "Everyday spend", amount: "−" + Self.money(dailyTotal)),
            BreakdownRow(label: "Left at end of month", amount: signed(leftAtEnd), tone: .total, isTotal: true),
        ]
    }

    // MARK: - Month navigation

    var monthLabel: String {
        if monthOffset == 0 { return "This Month" }
        let months = ["January", "February", "March", "April", "May", "June",
                      "July", "August", "September", "October", "November", "December"]
        return months[((6 + monthOffset) % 12 + 12) % 12]
    }
    func previousMonth() { monthOffset -= 1 }
    func nextMonth() { monthOffset += 1 }
}
