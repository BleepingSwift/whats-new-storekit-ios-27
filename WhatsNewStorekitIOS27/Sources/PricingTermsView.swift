import SwiftUI
import StoreKit

@available(iOS 26.4, *)
@MainActor
final class PricingTermsViewModel: ObservableObject {
    @Published var product: Product?
    @Published var monthlyPrice: String?
    @Published var totalCommitmentPrice: Decimal?
    @Published var loadError: String?

    func loadProduct(id: String) async {
        do {
            let products = try await Product.products(for: [id])
            let product = products.first
            self.product = product

            let pricingTerms = product?.subscription?.pricingTerms
                .first(where: { $0.billingPlanType == .monthly })

            if let pricingTerms {
                self.monthlyPrice = pricingTerms.billingDisplayPrice
                self.totalCommitmentPrice = pricingTerms.commitmentInfo.price
            }
        } catch {
            self.loadError = error.localizedDescription
        }
    }
}

@available(iOS 26.4, *)
struct PricingTermsView: View {
    @StateObject private var viewModel = PricingTermsViewModel()
    private let productID = "com.example.premium.monthly"

    var body: some View {
        Form {
            Section("Product") {
                if let product = viewModel.product {
                    Text(product.displayName)
                    Text(product.displayPrice)
                        .foregroundStyle(.secondary)
                } else if let loadError = viewModel.loadError {
                    Text(loadError)
                        .foregroundStyle(.red)
                } else {
                    Text("Loading…")
                        .foregroundStyle(.secondary)
                }
            }

            Section("Monthly Commitment Terms") {
                LabeledContent("Monthly Price", value: viewModel.monthlyPrice ?? "—")
                if let total = viewModel.totalCommitmentPrice {
                    LabeledContent("Total Commitment", value: "\(total)")
                } else {
                    LabeledContent("Total Commitment", value: "—")
                }
            }
        }
        .navigationTitle("Pricing Terms")
        .task {
            await viewModel.loadProduct(id: productID)
        }
    }
}

@available(iOS 26.4, *)
#Preview {
    NavigationStack {
        PricingTermsView()
    }
}