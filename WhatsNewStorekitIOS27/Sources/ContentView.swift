import SwiftUI
import StoreKit

struct ContentView: View {
    private let subscriptionGroupID = "3F19ED53"

    var body: some View {
        NavigationStack {
            List {
                if #available(iOS 26.4, *) {
                    Section("Subscription Store") {
                        NavigationLink("Subscription Store View") {
                            SubscriptionStore()
                        }
                    }
                }

                Section("Subscription Management") {
                    ManageSubscriptionsButton(subscriptionGroupID: subscriptionGroupID)
                }

                Section("Offer Codes") {
                    OfferCodeRedemption()
                }

                if #available(iOS 26.4, *) {
                    Section("Product Pricing") {
                        NavigationLink("Pricing Terms Example") {
                            PricingTermsView()
                        }
                    }

                    Section("Purchase Flow") {
                        NavigationLink("Purchase With Billing Plan") {
                            PurchaseFlowView()
                        }
                    }
                }
            }
            .navigationTitle("StoreKit Xcode 27")
        }
    }
}

#Preview {
    ContentView()
}