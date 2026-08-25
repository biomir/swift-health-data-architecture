import Foundation

public protocol HealthDataStore: Sendable {
    func observations(
        metric: String,
        from start: Date,
        to end: Date
    ) async throws -> [HealthObservation]
}

public actor InMemoryHealthDataStore: HealthDataStore {
    private let values: [HealthObservation]

    public init(values: [HealthObservation]) {
        self.values = values
    }

    public func observations(
        metric: String,
        from start: Date,
        to end: Date
    ) async throws -> [HealthObservation] {
        values
            .filter {
                $0.metric == metric &&
                $0.timestamp >= start &&
                $0.timestamp < end
            }
            .sorted { $0.timestamp < $1.timestamp }
    }
}
