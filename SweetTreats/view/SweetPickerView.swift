//
//  SweetPickerView.swift
//  SweetTreats
//
//  Created by Cheikh Ahmadou Diop on 11/12/2026.
//

import SwiftUI

// Choix de la sucrerie, avec l'option king size et la portion de churros
struct SweetPickerView: View {
    @Binding var order: Order

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            // Titre de la rubrique et prix de la sucrerie
            HStack {
                Text("Your sweet").font(.title2)
                Spacer()
                Text(order.sweetPrice.euros).font(.title2)
            }

            // Une ligne par sucrerie : bouton radio, image et nom, puis l'option propre à la sucrerie
            ForEach(Sweet.allCases) { sweet in
                HStack {
                    RadioButton(selected: order.sweet == sweet, action: { order.sweet = sweet }) {
                        Image(sweet.image)
                            .resizable()
                            .scaledToFit()
                            .frame(width: 40, height: 40)
                        Text(sweet.label)
                    }
                    Spacer()
                    switch sweet {
                    // Interrupteur king size, actif seulement si la crêpe est choisie
                    case .pancake:
                        Toggle("King size", isOn: $order.kingSize)
                            .fixedSize()
                            .disabled(!order.isKingSizeAvailable)
                    // Boutons - et + de la portion de churros
                    case .churros:
                        HStack {
                            Button("-") { order.removeChurros() }
                                .buttonStyle(.bordered)
                                .disabled(!order.canRemoveChurros)
                            Button("+") { order.addChurros() }
                                .buttonStyle(.bordered)
                                .disabled(!order.canAddChurros)
                            Text("\(order.churrosCount)")
                                .frame(width: 30)
                        }
                    // Pas d'option pour la gaufre
                    case .waffle:
                        EmptyView()
                    }
                }
            }
        }
    }
}
