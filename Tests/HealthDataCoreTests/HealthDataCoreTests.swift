import Foundation
import Testing
@testable import HealthDataCore

@Test
func dailyMeanIsDeterministic() throws {
    var calendar = Calendar(identifier: .gregorian)
    calendar.timeZone = TimeZone(secondsFromGMT: 0)!

    let base = Date(timeIntervalSince1970: 1_700_000_000)
    let observations = [
        HealthObservation(timestamp: base, metric: "hr", value: 60, unit: "bpm", source: "synthetic"),
        HealthObservation(timestamp: base.addingTimeInterval(60), metric: "hr", value: 70, unit: "bpm", source: "synthetic")
    ]

    let result = try DailyAggregator().summarize(
        observations,
        calendar: calendar,
        aggregation: .mean
    )

    #expect(result.count == 1)
    #expect(result[0].value == 65)
    #expect(result[0].count == 2)
}

@Test
func mixedUnitsAreRejected() throws {
    var calendar = Calendar(identifier: .gregorian)
    calendar.timeZone = TimeZone(secondsFromGMT: 0)!

    let base = Date(timeIntervalSince1970: 1_700_000_000)
    let observations = [
        HealthObservation(timestamp: base, metric: "distance", value: 1, unit: "km", source: "synthetic"),
        HealthObservation(timestamp: base.addingTimeInterval(60), metric: "distance", value: 1, unit: "mi", source: "synthetic")
    ]

    #expect(throws: AggregationError.mixedUnits) {
        try DailyAggregator().summarize(
            observations,
            calendar: calendar,
            aggregation: .sum
        )
    }
}

@Test
func inMemoryStoreFiltersRangeAndMetric() async throws {
    let base = Date(timeIntervalSince1970: 1_700_000_000)
    let store = InMemoryHealthDataStore(values: [
        HealthObservation(timestamp: base, metric: "steps", value: 100, unit: "count", source: "synthetic"),
        HealthObservation(timestamp: base.addingTimeInterval(10), metric: "hr", value: 65, unit: "bpm", source: "synthetic")
    ])

    let values = try await store.observations(
        metric: "steps",
        from: base.addingTimeInterval(-1),
        to: base.addingTimeInterval(100)
    )

    #expect(values.count == 1)
    #expect(values[0].metric == "steps")
}
