//
//  LineTone.swift
//  SpendTracker
//
//  Semantic color for a money amount shown in the UI.
//

import SwiftUI

enum LineTone {
    case primary, green, blue, secondary, total

    var color: Color {
        switch self {
        case .primary:   return AppTheme.label
        case .green:     return AppTheme.green
        case .blue:      return AppTheme.savingsBlue
        case .secondary: return AppTheme.ink(0.55)
        case .total:     return AppTheme.labelStrong
        }
    }
}
