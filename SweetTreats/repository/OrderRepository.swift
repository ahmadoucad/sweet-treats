//
//  OrderRepository.swift
//  SweetTreats
//
//  Created by Cheikh Ahmadou Diop on 11/12/2026.
//

import Combine

// API du repository :expose la commande en cours et prévient les vues de ses changements
protocol OrderRepository: ObservableObject {
    var order: Order { get }
}
