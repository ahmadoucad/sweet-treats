//
//  OrderRepositoryDummyImpl.swift
//  SweetTreats
//
//  Created by Cheikh Ahmadou Diop on 11/12/2026.
//

import Combine

// Implantation en mémoire : la commande est « publiée » pour que les vues se mettent à jour
class OrderRepositoryDummyImpl: OrderRepository {
    @Published var order = Order()
}
