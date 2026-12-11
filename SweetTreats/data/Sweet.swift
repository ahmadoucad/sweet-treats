//
//  Sweet.swift
//  SweetTreats
//
//  Created by Cheikh Ahmadou Diop on 07/12/2026.
//

// Les trois sucreries proposées, utilisables dans une liste (CaseIterable, Identifiable)
enum Sweet: String, CaseIterable, Identifiable {
    case pancake
    case waffle
    case churros

    // Identifiant unique demandé par Identifiable : le nom brut du cas
    var id: String { rawValue }

    // Nom affiché à l'écran
    var label: String {
        switch self {
        case .pancake: return "Pancake"
        case .waffle: return "Waffle"
        case .churros: return "Churros"
        }
    }

    // Nom de l'image dans les Assets
    var image: String { rawValue }
}
