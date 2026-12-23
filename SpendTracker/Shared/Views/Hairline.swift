//
//  Hairline.swift
//  SpendTracker
//
//  0.5pt hairline used to separate rows inside cards.
//

import SwiftUI

struct Hairline: View {
    var opacity: Double = 0.08

    var body: some View {
        Rectangle()
            .fill(Color.black.opacity(opacity))
            .frame(height: 0.5)
    }
}
