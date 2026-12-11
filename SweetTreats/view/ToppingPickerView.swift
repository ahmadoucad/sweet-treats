//
//  ToppingPickerView.swift
//  SweetTreats
//
//  Created by Cheikh Ahmadou Diop on 11/12/2026.
//

import SwiftUI

// Choix de la garniture ; la confiture est désactivée pour les churros
struct ToppingPickerView: View {
    @Binding var order: Order

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            // Titre de la rubrique
            Text("Topping").font(.title2)

            // Une ligne par garniture : bouton radio, nom et prix
            ForEach(Topping.allCases) { topping in
                HStack {
                    RadioButton(selected: order.topping == topping, action: { order.topping = topping }) {
                        Text(topping.label)
                    }
                    Spacer()
                    Text(topping == .none ? "free" : topping.price.euros)
                }
                .disabled(!order.isAvailable(topping))
            }
        }
    }
}
