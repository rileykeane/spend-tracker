//
//  BudgetView.swift
//  SpendTracker
//
//  The Budget screen — a monthly income / expense calculator, rebuilt 1:1
//  from the Spend Tracker design. Presentation only: everything it shows
//  comes from BudgetViewModel; edits flow back through it.
//

import SwiftUI

struct BudgetView: View {
    @State private var model = BudgetViewModel()
    @State private var showDailySheet = false
    @State private var showInfoSheet = false

    var body: some View {
        ZStack {
            AppTheme.background.ignoresSafeArea()

            ScrollView {
                VStack(spacing: 0) {
                    header
                        .padding(.horizontal, 2)
                        .padding(.top, 6)

                    leftAtEndCard
                        .padding(.top, 8)

                    dailySpendingCard
                        .padding(.top, 12)

                    section(title: "Income", rows: model.incomeRows)
                        .padding(.top, 12)

                    section(title: "Expenses", rows: model.expenseRows)
                        .padding(.top, 12)

                    section(title: "Savings", rows: model.savingsRows)
                        .padding(.top, 12)
                }
                .padding(.horizontal, 21)
                .padding(.top, 4)
                .padding(.bottom, 16)
            }
        }
        .sheet(isPresented: $showDailySheet, onDismiss: { model.save() }) {
            DailySpendingSheet(model: model)
        }
        .sheet(isPresented: $showInfoSheet) {
            BudgetInfoSheet(model: model)
        }
    }

    // MARK: Header

    private var header: some View {
        HStack {
            Text("Budget")
                .font(.system(size: 26, weight: .bold))
                .tracking(-0.5)
                .foregroundStyle(AppTheme.label)
            Spacer()
            MonthStepper(
                label: model.monthLabel,
                onPrevious: { model.previousMonth() },
                onNext: { model.nextMonth() }
            )
        }
    }

    // MARK: Left at end of month (green gradient card)

    private var leftAtEndCard: some View {
        VStack(alignment: .leading, spacing: 5) {
            HStack(spacing: 7) {
                Text("Left at end of month")
                    .font(.system(size: 13, weight: .semibold))
                    .foregroundStyle(.white.opacity(0.92))
                Button { showInfoSheet = true } label: {
                    Image(systemName: "info.circle")
                        .font(.system(size: 14))
                        .foregroundStyle(.white.opacity(0.85))
                }
                .buttonStyle(.plain)
            }
            Text(model.leftLabel)
                .font(.system(size: 42, weight: .bold))
                .tracking(-1.3)
                .foregroundStyle(.white)
                .contentTransition(.numericText())
                .animation(.snappy, value: model.leftAtEnd)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(.horizontal, 18)
        .padding(.vertical, 14)
        .background(AppTheme.greenGradient, in: RoundedRectangle(cornerRadius: 20, style: .continuous))
        .shadow(color: AppTheme.green.opacity(0.42), radius: 13, y: 8)
    }

    // MARK: Daily Spending card

    private var dailySpendingCard: some View {
        Button { showDailySheet = true } label: {
            HStack(spacing: 7) {
                VStack(alignment: .leading, spacing: 2) {
                    Text("Daily Spending")
                        .font(.system(size: 14, weight: .semibold))
                        .foregroundStyle(AppTheme.label)
                    Text(model.dailySubtitle)
                        .font(.system(size: 12, weight: .medium))
                        .foregroundStyle(AppTheme.ink(0.45))
                }
                Spacer()
                Text(model.dailyTotalLabel)
                    .font(.system(size: 16, weight: .bold))
                    .monospacedDigit()
                    .foregroundStyle(AppTheme.label)
                    .contentTransition(.numericText())
                    .animation(.snappy, value: model.dailyTotal)
                Image(systemName: "chevron.right")
                    .font(.system(size: 13, weight: .semibold))
                    .foregroundStyle(AppTheme.ink(0.3))
            }
            .padding(.horizontal, 16)
            .padding(.vertical, 13)
            .contentShape(Rectangle())
            .cardSurface(cornerRadius: 16)
        }
        .buttonStyle(.plain)
    }

    // MARK: Section (Income / Expenses / Savings)

    private func section(title: String, rows: [AmountRow]) -> some View {
        VStack(spacing: 6) {
            SectionHeader(title: title)
                .padding(.horizontal, 2)
            MoneyCard(rows: rows)
        }
    }
}

// MARK: - Components

private struct MonthStepper: View {
    let label: String
    let onPrevious: () -> Void
    let onNext: () -> Void

    var body: some View {
        HStack(spacing: 10) {
            circleButton("chevron.left", action: onPrevious)
            Text(label)
                .font(.system(size: 13, weight: .semibold))
                .foregroundStyle(AppTheme.ink(0.6))
                .frame(minWidth: 74)
            circleButton("chevron.right", action: onNext)
        }
    }

    private func circleButton(_ systemImage: String, action: @escaping () -> Void) -> some View {
        Button(action: action) {
            Image(systemName: systemImage)
                .font(.system(size: 12, weight: .semibold))
                .foregroundStyle(AppTheme.ink(0.55))
                .frame(width: 26, height: 26)
                .background(AppTheme.ink(0.06), in: Circle())
        }
        .buttonStyle(.plain)
    }
}

private struct SectionHeader: View {
    let title: String

    var body: some View {
        HStack {
            Text(title.uppercased())
                .font(.system(size: 12, weight: .semibold))
                .tracking(0.5)
                .foregroundStyle(AppTheme.ink(0.4))
            Spacer()
            AddCircleButton()
        }
    }
}

private struct AddCircleButton: View {
    var action: () -> Void = {}

    var body: some View {
        Button(action: action) {
            Image(systemName: "plus")
                .font(.system(size: 13, weight: .medium))
                .foregroundStyle(AppTheme.green)
                .frame(width: 24, height: 24)
                .background(AppTheme.green.opacity(0.14), in: Circle())
        }
        .buttonStyle(.plain)
    }
}

private struct MoneyCard: View {
    let rows: [AmountRow]

    var body: some View {
        VStack(spacing: 0) {
            ForEach(Array(rows.enumerated()), id: \.element.id) { index, row in
                if index > 0 { Hairline() }
                MoneyRow(row: row)
            }
        }
        .padding(EdgeInsets(top: 2, leading: 15, bottom: 2, trailing: 15))
        .cardSurface(cornerRadius: 14)
    }
}

private struct MoneyRow: View {
    let row: AmountRow

    var body: some View {
        HStack {
            Text(row.name)
                .font(.system(size: 14, weight: .semibold))
                .foregroundStyle(AppTheme.label)
            Spacer()
            Text(row.amount)
                .font(.system(size: 14, weight: .semibold))
                .monospacedDigit()
                .foregroundStyle(row.tone.color)
        }
        .padding(.vertical, 11)
    }
}

#Preview {
    BudgetView()
        .tint(AppTheme.green)
        .preferredColorScheme(.light)
}
