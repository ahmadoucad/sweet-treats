//
//  Extra.swift
//  SweetTreats
//
//  Created by Cheikh Ahmadou Diop on 07/12/2026.
//

// Les ingrédients supplémentaires
enum Extra: String, CaseIterable, Identifiable {
    case whippedCream
    case hazelnuts

    // Identifiant unique
    var id: String { rawValue }

    // Nom affiché à l'écran
    var label: String {
        switch self {
        case .whippedCream: return "Whipped cream"
        case .hazelnuts: return "Hazelnuts"
        }
    }

    // Nom en minuscules, utilisé dans le résumé et le mail
    var name: String {
        switch self {
        case .whippedCream: return "whipped cream"
        case .hazelnuts: return "hazelnuts"
        }
    }

    // Prix de l'ingrédient
    var price: Double {
        switch self {
        case .whippedCream: return 0.95
        case .hazelnuts: return 1.30
        }
    }
}
