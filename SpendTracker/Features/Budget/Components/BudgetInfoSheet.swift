//
//  BudgetInfoSheet.swift
//  SpendTracker
//
//  Explains how "Left at end of month" is calculated, with the full
//  income / bills / savings / spend breakdown. Opened from the green card's
//  info button on the Budget screen. Numbers track the live model.
//

import SwiftUI

struct BudgetInfoSheet: View {
    let model: BudgetViewModel
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            HStack {
                Text("Left at end of month")
                    .font(.system(size: 18, weight: .bold))
                    .foregroundStyle(AppTheme.label)
                Spacer()
                Button("Done") { dismiss() }
                    .font(.system(size: 14, weight: .semibold))
                    .foregroundStyle(AppTheme.green)
            }
            .padding(.bottom, 10)

            Text(model.breakdownExplainer)
                .font(.system(size: 13.5, weight: .medium))
                .foregroundStyle(AppTheme.ink(0.6))
                .lineSpacing(3)
                .fixedSize(horizontal: false, vertical: true)

            VStack(spacing: 0) {
                ForEach(Array(model.breakdown.enumerated()), id: \.element.id) { index, row in
                    if index > 0 { Hairline(opacity: row.isTotal ? 0.14 : 0.06) }
                    breakdownRow(row)
                }
            }
            .padding(EdgeInsets(top: 2, leading: 16, bottom: 2, trailing: 16))
            .cardSurface(cornerRadius: 16)
            .padding(.top, 14)

            Spacer(minLength: 0)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(.horizontal, 22)
        .padding(.top, 14)
        .presentationDetents([.medium])
        .presentationDragIndicator(.visible)
        .presentationBackground(AppTheme.background)
    }

    private func breakdownRow(_ row: BreakdownRow) -> some View {
        HStack {
            Text(row.label)
                .font(.system(size: 14, weight: row.isTotal ? .bold : .medium))
                .foregroundStyle(row.isTotal ? AppTheme.labelStrong : AppTheme.ink(0.6))
            Spacer()
            Text(row.amount)
                .font(.system(size: 14, weight: row.isTotal ? .bold : .semibold))
                .monospacedDigit()
                .foregroundStyle(row.tone.color)
        }
        .padding(.vertical, 11)
    }
}

#Preview {
    Color.clear.sheet(isPresented: .constant(true)) {
        BudgetInfoSheet(model: BudgetViewModel())
    }
}
