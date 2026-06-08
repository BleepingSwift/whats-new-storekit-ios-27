import StoreKit
import SwiftUI

@available(iOS 26.4, *)
struct SubscriptionStore: View {
    var body: some View {
        SubscriptionStoreView(groupID: "3F19ED53") {
            VStack(spacing: 12) {
                Text("Premium Access")
                    .font(.largeTitle.bold())
                Text("Unlock all features with a monthly commitment plan.")
                    .font(.body)
                    .multilineTextAlignment(.center)
                    .foregroundStyle(.secondary)
            }
            .padding()
        }
        .preferredSubscriptionPricingTerms { _, subscriptionInfo in
            subscriptionInfo.pricingTerms.first {
                $0.billingPlanType == .monthly
            }
        }
    }
}

@available(iOS 26.4, *)
#Preview {
    SubscriptionStore()
}