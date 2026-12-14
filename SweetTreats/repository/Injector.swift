//
//  Injector.swift
//  SweetTreats
//
//  Created by Cheikh Ahmadou Diop on 11/12/2026.
//

// Injection : repository et service de mail créés une seule fois (singletons) et partagés par les vues
class Injector {
    static let orderRepository = OrderRepositoryDummyImpl()
    static let mailService: MailService = MailServiceImpl()
}
