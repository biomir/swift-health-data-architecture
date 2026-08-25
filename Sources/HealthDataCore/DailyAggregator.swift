import Foundation

public enum Aggregation: Sendable {
    case mean
    case sum
    case minimum
    case maximum
}

public struct DailySummary: Sendable, Equatable {
    public let dayStart: Date
    public let metric: String
    public let unit: String
    public let value: Double
    public let count: Int
}

public enum AggregationError: Error, Equatable {
    case mixedUnits
}

public struct DailyAggregator: Sendable {
    public init() {}

    public func summarize(
        _ observations: [HealthObservation],
        calendar: Calendar,
        aggregation: Aggregation
    ) throws -> [DailySummary] {
        let units = Set(observations.map(\.unit))
        if units.count > 1 {
            throw AggregationError.mixedUnits
        }

        let grouped = Dictionary(grouping: observations) {
            calendar.startOfDay(for: $0.timestamp)
        }

        return grouped.keys.sorted().compactMap { day in
            guard let group = grouped[day], !group.isEmpty else { return nil }
            let values = group.map(\.value)

            let aggregate: Double
            switch aggregation {
            case .mean:
                aggregate = values.reduce(0, +) / Double(values.count)
            case .sum:
                aggregate = values.reduce(0, +)
            case .minimum:
                aggregate = values.min()!
            case .maximum:
                aggregate = values.max()!
            }

            return DailySummary(
                dayStart: day,
                metric: group[0].metric,
                unit: group[0].unit,
                value: aggregate,
                count: group.count
            )
        }
    }
}
