#if canImport(HealthKit)
import Foundation
import HealthKit

/// Platform adapter boundary.
///
/// A production implementation would own HealthKit authorization, predicate
/// construction, unit conversion, source metadata, error handling, and query
/// cancellation. Those concerns are intentionally not mixed into the domain
/// aggregation layer.
public final class HealthKitStoreBoundary: @unchecked Sendable {
    public let store: HKHealthStore

    public init(store: HKHealthStore = HKHealthStore()) {
        self.store = store
    }
}
#endif
