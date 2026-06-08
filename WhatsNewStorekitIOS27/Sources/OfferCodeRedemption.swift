import SwiftUI
import StoreKit

struct OfferCodeRedemption: View {
    @State private var presentingOfferCodeSheet = false
    @State private var statusMessage: String?

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Button("Redeem Offer Code") {
                presentingOfferCodeSheet = true
            }
            .offerCodeRedemption(isPresented: $presentingOfferCodeSheet) { result in
                switch result {
                case .success:
                    statusMessage = "Offer code redemption completed"
                case .failure(let error):
                    statusMessage = "Redemption failed: \(error.localizedDescription)"
                }
            }

            if let statusMessage {
                Text(statusMessage)
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }
        }
    }
}

#Preview {
    OfferCodeRedemption()
}