//
//  Topping.swift
//  SweetTreats
//
//  Created by Cheikh Ahmadou Diop on 07/12/2026.
//

// Les garnitures possibles
enum Topping: String, CaseIterable, Identifiable {
    case none
    case sugar
    case chocolate
    case marmelade

    // Identifiant unique demandé par Identifiable
    var id: String { rawValue }

    // Nom affiché à l'écran
    var label: String {
        switch self {
        case .none: return "None"
        case .sugar: return "Sugar"
        case .chocolate: return "Chocolate"
        case .marmelade: return "Marmelade"
        }
    }

    // Prix de la garniture
    var price: Double {
        switch self {
        case .none: return 0
        case .sugar: return 0.50
        case .chocolate: return 2.00
        case .marmelade: return 1.50
        }
    }
}
