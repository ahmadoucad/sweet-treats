//
//  Order.swift
//  SweetTreats
//
//  Created by Cheikh Ahmadou Diop on 07/12/2026.
//

// La commande en cours, avec ses règles, son prix et ses textes
struct Order {
    // Sucrerie choisie ; un changement applique les règles du sujet
    var sweet: Sweet = .pancake {
        didSet {
            if sweet != .pancake {
                kingSize = false
            }
            if sweet == .churros {
                if topping == .marmelade {
                    topping = .none
                }
                extras = []
            }
        }
    }

    // Choix de l'utilisateur et commentaire saisi sur le second écran
    var kingSize = false
    var churrosCount = 5
    var topping: Topping = .none
    var extras: Set<Extra> = []
    var comment = ""

    // King size disponible seulement pour la crêpe
    var isKingSizeAvailable: Bool {
        sweet == .pancake
    }

    // Bouton « - » actif seulement pour les churros, au-dessus de 5
    var canRemoveChurros: Bool {
        sweet == .churros && churrosCount > 5
    }

    // Bouton « + » actif seulement pour les churros, en dessous de 15
    var canAddChurros: Bool {
        sweet == .churros && churrosCount < 15
    }

    // Extras indisponibles pour les churros
    var areExtrasAvailable: Bool {
        sweet != .churros
    }

    // Confiture indisponible pour les churros
    func isAvailable(_ topping: Topping) -> Bool {
        !(sweet == .churros && topping == .marmelade)
    }

    // Diminuer la portion de churros de 5
    mutating func removeChurros() {
        if canRemoveChurros {
            churrosCount -= 5
        }
    }

    // Augmenter la portion de churros de 5
    mutating func addChurros() {
        if canAddChurros {
            churrosCount += 5
        }
    }

    // Cocher ou décocher un ingrédient supplémentaire
    mutating func toggle(_ extra: Extra) {
        if extras.contains(extra) {
            extras.remove(extra)
        } else {
            extras.insert(extra)
        }
    }

    // Prix de la sucrerie seule, selon la grille du sujet
    var sweetPrice: Double {
        switch sweet {
        case .pancake:
            return kingSize ? 3.95 : 2.95
        case .waffle:
            return 3.50
        case .churros:
            switch churrosCount {
            case 5: return 3.00
            case 10: return 5.50
            default: return 7.50
            }
        }
    }

    // Prix total : sucrerie, garniture et extras
    var price: Double {
        sweetPrice + topping.price + sortedExtras.reduce(0) { $0 + $1.price }
    }

    // Extras choisis, toujours dans le même ordre
    var sortedExtras: [Extra] {
        Extra.allCases.filter { extras.contains($0) }
    }

    // Titre de la commande,
    var title: String {
        switch sweet {
        case .pancake: return kingSize ? "Pancake king size" : "Pancake"
        case .waffle: return "Waffle"
        case .churros: return "\(churrosCount) churros"
        }
    }

    // Résumé du second écran, par exemple « 5 churros with sugar »
    var summary: String {
        let additions = (topping == .none ? [] : [topping.rawValue]) + sortedExtras.map { $0.name }
        if additions.isEmpty {
            return title
        }
        return "\(title) with \(additions.joined(separator: ", "))"
    }

    // Texte du mail
    var mailBody: String {
        let sweetLine: String
        switch sweet {
        case .pancake: sweetLine = "* pancake: \(kingSize ? "king size" : "normal size")"
        case .waffle: sweetLine = "* waffle: 1"
        case .churros: sweetLine = "* churros: \(churrosCount)"
        }
        let extrasText = sortedExtras.isEmpty ? "none" : sortedExtras.map { $0.name }.joined(separator: ", ")
        return """
        My order:
        \(sweetLine)
        * topping: \(topping.rawValue)
        * extras: \(extrasText)

        My comment:
        \(comment)
        """
    }
}
