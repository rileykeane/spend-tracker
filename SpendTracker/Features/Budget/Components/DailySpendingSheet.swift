//
//  DailySpendingSheet.swift
//  SpendTracker
//
//  The "Daily Spending" detail sheet opened from the Budget screen.
//  A native segmented control switches between a flat daily amount and a
//  custom per-weekday breakdown. Every amount is an editable AmountField;
//  the projected totals (and the Budget screen behind it) update live.
//

import SwiftUI

struct DailySpendingSheet: View {
    @Bindable var model: BudgetViewModel
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            HStack {
                Text("Daily Spending")
                    .font(.system(size: 18, weight: .bold))
                    .foregroundStyle(AppTheme.label)
                Spacer()
                Button("Done") { dismiss() }
                    .font(.system(size: 14, weight: .semibold))
                    .foregroundStyle(AppTheme.green)
            }
            .padding(.bottom, 14)

            Picker("Mode", selection: $model.dailyMode) {
                ForEach(DailyMode.allCases) { Text($0.title).tag($0) }
            }
            .pickerStyle(.segmented)
            .padding(.bottom, 16)

            ScrollView {
                switch model.dailyMode {
                case .custom: customContent
                case .fixed:  fixedContent
                }
            }
            .scrollDismissesKeyboard(.interactively)
        }
        .frame(maxHeight: .infinity, alignment: .top)
        .padding(.horizontal, 22)
        .padding(.top, 14)
        .presentationDetents([.medium, .large])
        .presentationDragIndicator(.visible)
        .presentationBackground(AppTheme.background)
    }

    // MARK: Custom (per weekday)

    private var customContent: some View {
        VStack(alignment: .leading, spacing: 0) {
            sectionLabel("Amount per weekday")
            VStack(spacing: 0) {
                ForEach(Array(model.weekdays.enumerated()), id: \.element.id) { index, weekday in
                    if index > 0 { Hairline(opacity: 0.06) }
                    weekdayRow(index: index, weekday: weekday)
                }
            }
            .padding(EdgeInsets(top: 2, leading: 16, bottom: 2, trailing: 16))
            .cardSurface(cornerRadius: 14)

            Text("≈ \(model.customProjectedLabel) projected this month")
                .font(.system(size: 12.5, weight: .medium))
                .foregroundStyle(AppTheme.ink(0.45))
                .padding(.top, 9)
                .padding(.horizontal, 2)
        }
    }

    // MARK: Fixed (flat daily amount)

    private var fixedContent: some View {
        VStack(alignment: .leading, spacing: 0) {
            sectionLabel("Amount per day")
            HStack(spacing: 3) {
                HStack(spacing: 1) {
                    Text("$")
                    AmountField(value: $model.fixedDaily, size: 30, minWidth: 60)
                        .fixedSize()
                }
                .font(.system(size: 30, weight: .bold))
                .foregroundStyle(AppTheme.label)

                Spacer()
                Text("/ day")
                    .font(.system(size: 13, weight: .medium))
                    .foregroundStyle(AppTheme.ink(0.4))
            }
            .padding(.horizontal, 16)
            .padding(.vertical, 14)
            .cardSurface(cornerRadius: 14)

            Text(model.fixedProjectedSubtitle)
                .font(.system(size: 12.5, weight: .medium))
                .foregroundStyle(AppTheme.ink(0.45))
                .padding(.top, 9)
                .padding(.horizontal, 2)
        }
    }

    private func weekdayRow(index: Int, weekday: WeekdayAllowance) -> some View {
        HStack {
            VStack(alignment: .leading, spacing: 1) {
                Text(weekday.day)
                    .font(.system(size: 15, weight: .semibold))
                    .foregroundStyle(AppTheme.label)
                Text("\(weekday.occurrences) this month")
                    .font(.system(size: 12, weight: .medium))
                    .foregroundStyle(AppTheme.ink(0.42))
            }
            Spacer()
            HStack(spacing: 1) {
                Text("$")
                AmountField(value: $model.weekdays[index].amount, size: 15, monospacedDigits: true)
                    .fixedSize()
            }
            .font(.system(size: 15, weight: .bold))
            .monospacedDigit()
            .foregroundStyle(AppTheme.label)
            .padding(.horizontal, 10)
            .padding(.vertical, 4)
            .background(AppTheme.ink(0.05), in: RoundedRectangle(cornerRadius: 9, style: .continuous))
        }
        .padding(.vertical, 11)
    }

    private func sectionLabel(_ text: String) -> some View {
        Text(text.uppercased())
            .font(.system(size: 12, weight: .semibold))
            .tracking(0.5)
            .foregroundStyle(AppTheme.ink(0.4))
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(.horizontal, 2)
            .padding(.bottom, 8)
    }
}

#Preview {
    Color.clear.sheet(isPresented: .constant(true)) {
        DailySpendingSheet(model: BudgetViewModel())
    }
}
