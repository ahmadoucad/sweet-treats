//
//  MailService.swift
//  SweetTreats
//
//  Created by Cheikh Ahmadou Diop on 14/12/2026.
//

// API du service d'envoi de mail : renvoie false si aucune application de mail n'est disponible
protocol MailService {
    func send(to recipient: String, subject: String, body: String) -> Bool
}
