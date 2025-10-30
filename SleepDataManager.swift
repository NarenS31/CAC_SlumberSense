//
//  SleepDataManager.swift
//  test
//
//  Created by naren sara on 06/28/25.
//

import Foundation

struct SleepEntry: Codable, Identifiable {
    let id = UUID()
    let bedtime: Date
    let wakeTime: Date
    let interruptions: Int
    let score: Int
    
    // New fields for stacked bar
    let durationScore: Double
    let consistencyScore: Double
    let interruptionScore: Double
    let qualityScore: Double
    
    // Times of interruptions (for now, distribute evenly)
    var interruptionTimes: [Date] {
        guard interruptions > 0 else { return [] }
        let interval = wakeTime.timeIntervalSince(bedtime) / Double(interruptions + 1)
        return (1...interruptions).map { i in
            bedtime.addingTimeInterval(Double(i) * interval)
        }
    }
}

class SleepDataManager {
    static let shared = SleepDataManager()
    private let key = "sleepEntries"
    
    func save(entry: SleepEntry) {
        var entries = fetchEntries()
        entries.append(entry)
        if let data = try? JSONEncoder().encode(entries) {
            UserDefaults.standard.set(data, forKey: key)
        }
    }
    
    func fetchEntries() -> [SleepEntry] {
        if let data = UserDefaults.standard.data(forKey: key),
           let entries = try? JSONDecoder().decode([SleepEntry].self, from: data) {
            return entries
        }
        return []
    }
}
