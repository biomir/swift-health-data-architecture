import Foundation

public struct HealthObservation: Sendable, Equatable {
    public let timestamp: Date
    public let metric: String
    public let value: Double
    public let unit: String
    public let source: String

    public init(
        timestamp: Date,
        metric: String,
        value: Double,
        unit: String,
        source: String
    ) {
        self.timestamp = timestamp
        self.metric = metric
        self.value = value
        self.unit = unit
        self.source = source
    }
}
