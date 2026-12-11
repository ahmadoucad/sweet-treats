//
//  OrderView.swift
//  SweetTreats
//
//  Created by Cheikh Ahmadou Diop on 11/12/2026.
//

import SwiftUI

// Premier écran : la commande, reliée au repository
struct OrderView: View {
    // Source des données, créée dans la vue la plus haute et partagée par liaison
    @StateObject var repository = Injector.orderRepository

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 24) {
                // Titre de l'écran
                Text("Sweet Treats").font(.largeTitle)

                // Les trois rubriques, liées à la commande du repository
                SweetPickerView(order: $repository.order)
                ToppingPickerView(order: $repository.order)
                ExtrasView(order: $repository.order)

                // Prix total, recalculé à chaque modification
                HStack {
                    Text("Price").font(.title2)
                    Spacer()
                    Text(repository.order.price.euros).font(.title2)
                }
            }
            .padding()
        }
    }
}

// Prévisualisation de l'écran de commande
#Preview {
    OrderView()
}
