//
//  Injector.swift
//  SweetTreats
//
//  Created by Cheikh Ahmadou Diop on 11/12/2026.
//

// Injection : le repository créé une seule fois et partagé par les vues
class Injector {
    static let orderRepository = OrderRepositoryDummyImpl()
}
