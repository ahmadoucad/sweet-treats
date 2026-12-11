//
//  SweetTreatsApp.swift
//  SweetTreats
//
//  Created by Cheikh Ahmadou Diop on 07/12/2026.
//

import SwiftUI

// Point d'entrée de l'application : la fenêtre présente l'écran de commande
@main
struct SweetTreatsApp: App {
    var body: some Scene {
        WindowGroup {
            OrderView()
        }
    }
}
