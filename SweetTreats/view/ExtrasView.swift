//
//  ExtrasView.swift
//  SweetTreats
//
//  Created by Cheikh Ahmadou Diop on 11/12/2026.
//

import SwiftUI

// Choix des ingrédients supplémentaires, désactivés pour les churros
struct ExtrasView: View {
    @Binding var order: Order

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            // Titre de la rubrique
            Text("Extras").font(.title2)

            // Une ligne par extra : case à cocher, nom et prix
            ForEach(Extra.allCases) { extra in
                HStack {
                    CheckBox(checked: order.extras.contains(extra), action: { order.toggle(extra) }) {
                        Text(extra.label)
                    }
                    Spacer()
                    Text(extra.price.euros)
                }
            }
        }
        .disabled(!order.areExtrasAvailable)
    }
}
