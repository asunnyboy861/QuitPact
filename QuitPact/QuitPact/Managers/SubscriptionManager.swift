import StoreKit
import Foundation
import Observation

@Observable
final class SubscriptionManager {
    var products: [Product] = []
    var purchasedProductIDs: Set<String> = []
    var isProUser: Bool = false
    var isLoading = false

    private let productIDs = [
        "com.zzoutuo.QuitPact.pro.monthly",
        "com.zzoutuo.QuitPact.pro.yearly"
    ]

    var transactionListener: Task<Void, Never>?

    init() {
        transactionListener = listenForTransactions()
        Task { await loadProducts() }
    }

    deinit {
        transactionListener?.cancel()
    }

    func loadProducts() async {
        isLoading = true
        defer { isLoading = false }
        do {
            let storeProducts = try await Product.products(for: productIDs)
            products = storeProducts.sorted { $0.price < $1.price }
            await updatePurchaseStatus()
        } catch {}
    }

    func purchase(_ product: Product) async throws -> StoreKit.Transaction? {
        let result = try await product.purchase()

        switch result {
        case .success(let verification):
            let transaction = try checkVerified(verification)
            await updatePurchaseStatus()
            await transaction.finish()
            return transaction
        case .userCancelled:
            return nil
        case .pending:
            return nil
        @unknown default:
            return nil
        }
    }

    func restorePurchases() async {
        do {
            try await AppStore.sync()
            await updatePurchaseStatus()
        } catch {}
    }

    private func listenForTransactions() -> Task<Void, Never> {
        Task.detached { [weak self] in
            for await result in Transaction.updates {
                do {
                    let transaction = try self?.checkVerified(result)
                    await self?.updatePurchaseStatus()
                    await transaction?.finish()
                } catch {}
            }
        }
    }

    private func checkVerified<T>(_ result: VerificationResult<T>) throws -> T {
        switch result {
        case .unverified:
            throw StoreError.failedVerification
        case .verified(let safe):
            return safe
        }
    }

    private func updatePurchaseStatus() async {
        var purchasedIDs: Set<String> = []
        for productID in productIDs {
            if await isPurchased(productID) {
                purchasedIDs.insert(productID)
            }
        }
        purchasedProductIDs = purchasedIDs
        isProUser = !purchasedIDs.isEmpty
    }

    private func isPurchased(_ productID: String) async -> Bool {
        guard let result = await Transaction.currentEntitlement(for: productID) else {
            return false
        }
        guard let transaction = try? checkVerified(result) else {
            return false
        }
        return transaction.revocationDate == nil
    }

    var monthlyProduct: Product? {
        products.first { $0.id == "com.zzoutuo.QuitPact.pro.monthly" }
    }

    var yearlyProduct: Product? {
        products.first { $0.id == "com.zzoutuo.QuitPact.pro.yearly" }
    }

    var yearlySavingsPercent: Int {
        guard let monthly = monthlyProduct, let yearly = yearlyProduct else { return 0 }
        let monthlyYearly = monthly.price * 12
        let savings = (monthlyYearly - yearly.price) / monthlyYearly * 100
        return Int(truncating: savings as NSNumber)
    }
}

enum StoreError: Error {
    case failedVerification
}
