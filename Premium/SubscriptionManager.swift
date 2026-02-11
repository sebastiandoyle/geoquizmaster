import Foundation
import StoreKit

@MainActor
class SubscriptionManager: ObservableObject {
    @Published var products: [Product] = []
    @Published var purchasedProductIDs: Set<String> = []
    @Published var isLoading = false
    @Published var errorMessage: String?

    static let weeklyProductID = "com.sebastiandoyle.geoquizmaster.weekly"
    static let monthlyProductID = "com.sebastiandoyle.geoquizmaster.monthly"
    static let annualProductID = "com.sebastiandoyle.geoquizmaster.annual"

    static let allProductIDs: Set<String> = [
        weeklyProductID,
        monthlyProductID,
        annualProductID
    ]

    var isPremium: Bool {
        !purchasedProductIDs.isEmpty
    }

    var weeklyProduct: Product? {
        products.first { $0.id == Self.weeklyProductID }
    }

    var monthlyProduct: Product? {
        products.first { $0.id == Self.monthlyProductID }
    }

    var annualProduct: Product? {
        products.first { $0.id == Self.annualProductID }
    }

    init() {
        Task {
            await loadProducts()
            await updatePurchasedProducts()
        }

        // Listen for transaction updates
        Task {
            for await result in Transaction.updates {
                if case .verified(let transaction) = result {
                    await transaction.finish()
                    await updatePurchasedProducts()
                }
            }
        }
    }

    func loadProducts() async {
        isLoading = true
        errorMessage = nil

        do {
            products = try await Product.products(for: Self.allProductIDs)
            // Sort by price for consistent display (weekly, monthly, annual)
            products.sort { $0.price < $1.price }
        } catch {
            errorMessage = "Failed to load products: \(error.localizedDescription)"
            print("Failed to load products: \(error)")
        }

        isLoading = false
    }

    func updatePurchasedProducts() async {
        var purchased: Set<String> = []

        for await result in Transaction.currentEntitlements {
            if case .verified(let transaction) = result {
                if transaction.revocationDate == nil {
                    purchased.insert(transaction.productID)
                }
            }
        }

        purchasedProductIDs = purchased
    }

    func purchase(_ product: Product) async throws -> Bool {
        let result = try await product.purchase()

        switch result {
        case .success(let verification):
            if case .verified(let transaction) = verification {
                await transaction.finish()
                await updatePurchasedProducts()
                return true
            }
            return false
        case .userCancelled:
            return false
        case .pending:
            return false
        @unknown default:
            return false
        }
    }

    func restorePurchases() async {
        do {
            try await AppStore.sync()
            await updatePurchasedProducts()
        } catch {
            errorMessage = "Failed to restore purchases: \(error.localizedDescription)"
        }
    }

    // Helper for formatting prices
    func formattedPrice(for product: Product) -> String {
        product.displayPrice
    }

    func pricePerWeek(for product: Product) -> String? {
        switch product.id {
        case Self.annualProductID:
            let weeklyPrice = product.price / 52
            return weeklyPrice.formatted(.currency(code: product.priceFormatStyle.currencyCode ?? "USD"))
        case Self.monthlyProductID:
            let weeklyPrice = product.price / 4.33
            return weeklyPrice.formatted(.currency(code: product.priceFormatStyle.currencyCode ?? "USD"))
        default:
            return nil
        }
    }

    func savingsPercentage(for product: Product) -> Int? {
        guard product.id == Self.annualProductID,
              let monthly = monthlyProduct else { return nil }

        let yearlyAtMonthlyRate = monthly.price * 12
        let savings = (1 - (product.price / yearlyAtMonthlyRate)) * 100
        return NSDecimalNumber(decimal: savings).intValue
    }
}
