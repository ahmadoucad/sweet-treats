//
//  MailServiceImpl.swift
//  SweetTreats
//
//  Created by Cheikh Ahmadou Diop on 14/12/2026.
//

import UIKit

// Implantation : ouvre l'application Mail avec un lien mailto pré-rempli
class MailServiceImpl: MailService {
    func send(to recipient: String, subject: String, body: String) -> Bool {
        // Construction du lien mailto avec le destinataire, le titre et le message
        var components = URLComponents()
        components.scheme = "mailto"
        components.path = recipient
        components.queryItems = [
            URLQueryItem(name: "subject", value: subject),
            URLQueryItem(name: "body", value: body)
        ]

        // Échec si le lien est invalide ou si aucune application de mail ne peut l'ouvrir
        guard let url = components.url, UIApplication.shared.canOpenURL(url) else {
            return false
        }

        // Ouverture de l'application Mail
        UIApplication.shared.open(url)
        return true
    }
}
