import SwiftUI

// Second écran : résumé de la commande, commentaire du client et envoi du mail
struct SummaryView: View {
    // Commande liée au repository : le commentaire saisi y est enregistré
    @Binding var order: Order

    // Service de mail injecté, et état de l'alerte affichée si l'envoi est impossible
    let mailService = Injector.mailService
    @State private var showMailError = false

    var body: some View {
        VStack(alignment: .leading, spacing: 24) {
            // Image de la sucrerie, résumé de la commande et prix total
            HStack(spacing: 16) {
                Image(order.sweet.image)
                    .resizable()
                    .scaledToFit()
                    .frame(width: 120, height: 120)
                VStack(alignment: .leading, spacing: 8) {
                    Text(order.summary).font(.title3)
                    Text(order.price.euros).font(.title3)
                }
            }

            // Champ commentaire et bouton d'envoi, côte à côte comme sur la maquette
            Section(header: Text("Your comment").font(.headline)) {
                HStack(spacing: 16) {
                    TextField("Your comment", text: $order.comment)
                        .textFieldStyle(.roundedBorder)
                    Button("Send") {
                        if !mailService.send(to: "comment@sweet-treats.com", subject: "Comment", body: order.mailBody) {
                            showMailError = true
                        }
                    }
                    .buttonStyle(.borderedProminent)
                }
            }
        }
        .frame(maxHeight: .infinity, alignment: .top)
        .padding()
        .navigationTitle("Your order")
        // Alerte si aucune application de mail n'est disponible (simulateur) : affiche le texte qui aurait été envoyé
        .alert("No mail app available", isPresented: $showMailError) {
            Button("OK", role: .cancel) {}
        } message: {
            Text(order.mailBody)
        }
    }
}

// Prévisualisation avec une commande d'exemple
#Preview {
    NavigationStack {
        SummaryView(order: .constant(Order()))
    }
}
