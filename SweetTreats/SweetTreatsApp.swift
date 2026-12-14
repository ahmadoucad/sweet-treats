//
//  SweetTreatsApp.swift
//  SweetTreats
//
//  Created by Cheikh Ahmadou Diop on 07/12/2026.
//

import SwiftUI

// Point d'entrée : l'écran de commande est placé dans une NavigationStack qui gère la navigation
@main
struct SweetTreatsApp: App {
    var body: some Scene {
        WindowGroup {
            NavigationStack {
                OrderView()
            }
        }
    }
}
