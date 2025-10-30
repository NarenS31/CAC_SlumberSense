import Foundation

// MARK: - Simple Linear Regression
struct LinearRegression {
    var slope: Double = 0
    var intercept: Double = 0
    
    mutating func train(x: [Double], y: [Double]) {
        guard x.count == y.count && x.count > 1 else { return }
        
        let meanX = x.reduce(0, +) / Double(x.count)
        let meanY = y.reduce(0, +) / Double(y.count)
        
        let numerator = zip(x, y).map { ($0 - meanX) * ($1 - meanY) }.reduce(0, +)
        let denominator = x.map { pow($0 - meanX, 2) }.reduce(0, +)
        
        slope = numerator / denominator
        intercept = meanY - slope * meanX
    }
    
    func predict(_ x: Double) -> Double {
        return slope * x + intercept
    }
}

// MARK: - Pearson Correlation
func pearsonCorrelation(_ x: [Double], _ y: [Double]) -> Double? {
    guard x.count == y.count && x.count > 1 else { return nil }
    
    let meanX = x.reduce(0, +) / Double(x.count)
    let meanY = y.reduce(0, +) / Double(y.count)
    
    let numerator = zip(x, y).map { ($0 - meanX) * ($1 - meanY) }.reduce(0, +)
    let denominatorX = sqrt(x.map { pow($0 - meanX, 2) }.reduce(0, +))
    let denominatorY = sqrt(y.map { pow($0 - meanY, 2) }.reduce(0, +))
    
    let denominator = denominatorX * denominatorY
    return denominator != 0 ? numerator / denominator : nil
}

// MARK: - Sleep AI Analyzer
class SleepAIAnalyzer {
    static let shared = SleepAIAnalyzer()
    
    // Predict sleep score based on duration
    func predictScore(entries: [SleepEntry], duration: Double) -> Double? {
        let durations = entries.map { $0.wakeTime.timeIntervalSince($0.bedtime)/3600 }
        let scores = entries.map { Double($0.score) }
        var model = LinearRegression()
        model.train(x: durations, y: scores)
        return model.predict(duration)
    }
    
    // Correlation between sleep duration and score
    func durationCorrelation(entries: [SleepEntry]) -> Double? {
        let durations = entries.map { $0.wakeTime.timeIntervalSince($0.bedtime)/3600 }
        let scores = entries.map { Double($0.score) }
        return pearsonCorrelation(durations, scores)
    }
    
    // Correlation between interruptions and score
    func interruptionCorrelation(entries: [SleepEntry]) -> Double? {
        let interruptions = entries.map { Double($0.interruptions) }
        let scores = entries.map { Double($0.score) }
        return pearsonCorrelation(interruptions, scores)
    }
    
    // Correlation between sleep quality and score
    func qualityCorrelation(entries: [SleepEntry]) -> Double? {
        let qualities = entries.map { $0.qualityScore } // from SleepEntry
        let scores = entries.map { Double($0.score) }
        return pearsonCorrelation(qualities, scores)
    }
}
