//
//  SummaryView.swift
//  SweetTreats
//
//  Created by Cheikh Ahmadou Diop on 11/12/2026.
//

import SwiftUI

// Second écran : résumé de la commande et commentaire du client
struct SummaryView: View {
    // Commande liée au repository : le commentaire saisi y est enregistré
    @Binding var order: Order

    var body: some View {
        VStack(alignment: .leading, spacing: 24) {
            // Image de la sucrerie, résumé de la commande et prix total
            HStack(spacing: 16) {
                Image(order.sweet.image)
                    .resizable()
                    .scaledToFit()
                    .frame(width: 120, height: 120)
                VStack(alignment: .leading, spacing: 8) {
                    Text(order.summary).font(.title3)
                    Text(order.price.euros).font(.title3)
                }
            }

            // Champ texte du commentaire, avec son titre de rubrique
            Section(header: Text("Your comment").font(.headline)) {
                TextField("Your comment", text: $order.comment)
                    .textFieldStyle(.roundedBorder)
            }
        }
        .frame(maxHeight: .infinity, alignment: .top)
        .padding()
        .navigationTitle("Your order")
    }
}

// Prévisualisation avec une commande d'exemple
#Preview {
    NavigationStack {
        SummaryView(order: .constant(Order()))
    }
}
