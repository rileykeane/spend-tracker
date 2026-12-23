//
//  Color+Hex.swift
//  SpendTracker
//
//  Create a SwiftUI Color from a 24-bit RGB hex value, e.g. Color(hex: 0x1A9E57).
//

import SwiftUI

extension Color {
    init(hex: UInt) {
        self.init(
            .sRGB,
            red: Double((hex >> 16) & 0xFF) / 255,
            green: Double((hex >> 8) & 0xFF) / 255,
            blue: Double(hex & 0xFF) / 255,
            opacity: 1
        )
    }
}
