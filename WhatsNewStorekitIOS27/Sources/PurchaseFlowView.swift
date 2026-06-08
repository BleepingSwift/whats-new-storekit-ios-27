import SwiftUI
import StoreKit

@available(iOS 26.4, *)
@MainActor
final class PurchaseFlowViewModel: ObservableObject {
    @Published var product: Product?
    @Published var status: String = "Idle"

    func loadProduct(id: String) async {
        do {
            let products = try await Product.products(for: [id])
            self.product = products.first
        } catch {
            self.status = "Load failed: \(error.localizedDescription)"
        }
    }

    func purchase() async {
        guard let product else {
            status = "No product loaded"
            return
        }

        status = "Purchasing…"

        let result = try? await product.purchase(options: [.billingPlanType(.monthly)])

        switch result {
        case .success(let verification):
            switch verification {
            case .verified(let transaction):
                status = "Purchased \(transaction.productID)"
                await transaction.finish()
            case .unverified(_, let error):
                status = "Unverified: \(error.localizedDescription)"
            }
        case .userCancelled:
            status = "User cancelled"
        case .pending:
            status = "Pending approval"
        case .none:
            status = "Purchase failed"
        @unknown default:
            status = "Unknown result"
        }
    }
}

@available(iOS 26.4, *)
struct PurchaseFlowView: View {
    @StateObject private var viewModel = PurchaseFlowViewModel()
    private let productID = "com.example.premium.monthly"

    var body: some View {
        Form {
            Section("Product") {
                if let product = viewModel.product {
                    Text(product.displayName)
                    Text(product.displayPrice)
                        .foregroundStyle(.secondary)
                } else {
                    Text("Loading…")
                        .foregroundStyle(.secondary)
                }
            }

            Section("Status") {
                Text(viewModel.status)
            }

            Section {
                Button("Buy Monthly Plan") {
                    Task { await viewModel.purchase() }
                }
                .disabled(viewModel.product == nil)
            }
        }
        .navigationTitle("Purchase Flow")
        .task {
            await viewModel.loadProduct(id: productID)
        }
    }
}

@available(iOS 26.4, *)
#Preview {
    NavigationStack {
        PurchaseFlowView()
    }
}