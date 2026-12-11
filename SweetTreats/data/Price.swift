//
//  Price.swift
//  SweetTreats
//
//  Created by Cheikh Ahmadou Diop on 07/12/2026.
//

// La commande en cours, avec ses règles, son prix et ses textes
import Foundation

// Mise en forme d'un prix en euros
extension Double {
    var euros: String {
        String(format: "€ %.2f", self)
    }
}
