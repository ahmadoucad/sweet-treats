//
//  CheckBox.swift
//  SweetTreats
//
//  Created by Cheikh Ahmadou Diop on 11/12/2026.
//

import SwiftUI

// Case à cocher : carré coché ou vide, grisé si elle est désactivée
struct CheckBox<Label: View>: View {
    let checked: Bool
    let action: () -> Void
    @ViewBuilder let label: Label
    @Environment(\.isEnabled) private var isEnabled

    var body: some View {
        Button(action: action) {
            HStack(spacing: 12) {
                Image(systemName: checked ? "checkmark.square.fill" : "square")
                    .imageScale(.large)
                    .foregroundStyle(.tint)
                label
            }
        }
        .buttonStyle(.plain)
        .opacity(isEnabled ? 1 : 0.4)
    }
}
