import SwiftUI
import Charts

struct SleepTrendView: View {
    @State private var entries: [SleepEntry] = SleepDataManager.shared.fetchEntries()
    
    // MARK: - AI Analytics States
    @State private var isRunningAnalytics = false
    @State private var currentStep = 0
    @State private var showResults = false
    
    @State private var corrDuration: Double = 0
    @State private var corrInterruptions: Double = 0
    @State private var corrQuality: Double = 0
    @State private var predictedScoreIncrease: Double = 0
    @State private var aiInsights: [String] = []
    
    let analyzer = SleepAIAnalyzer.shared
    
    var body: some View {
        ScrollView {
            VStack(spacing: 16) {
                if entries.isEmpty {
                    Text("No sleep data yet.")
                        .foregroundColor(.gray)
                        .padding()
                } else {
                    legendView()
                    
                    ForEach(entries.sorted(by: { $0.bedtime > $1.bedtime })) { entry in
                        sleepCard(for: entry)
                    }
                    
                    // MARK: - Run Analytics Button
                    if !showResults {
                        Button(action: runAnalytics) {
                            Text(isRunningAnalytics ? "Running Analytics..." : "Run AI Analytics")
                                .font(.headline)
                                .frame(maxWidth: .infinity)
                                .padding()
                                .background(isRunningAnalytics ? Color.gray : Color.blue)
                                .foregroundColor(.white)
                                .cornerRadius(12)
                        }
                        .disabled(isRunningAnalytics)
                        .padding(.top, 20)
                    }
                    
                    // MARK: - Step-by-Step Analytics
                    if isRunningAnalytics {
                        analyticsStepView()
                            .padding(.top, 20)
                    }
                    
                    // MARK: - Final AI Insights
                    if showResults {
                        VStack(alignment: .leading, spacing: 16) {
                            Text("AI Insights")
                                .font(.title2)
                                .bold()
                            
                            correlationView(label: "Duration vs Sleep Score", correlation: corrDuration,
                                            advicePositive: "Longer sleep helps your score. Maintain consistent sleep length.",
                                            adviceNegative: "Short sleep lowers score. Aim for at least 8 hours.")
                            
                            correlationView(label: "Interruptions vs Sleep Score", correlation: corrInterruptions,
                                            advicePositive: "Fewer interruptions improve sleep score.",
                                            adviceNegative: "Frequent interruptions reduce score. Try a quieter sleep environment.")
                            
                            correlationView(label: "Quality vs Sleep Score", correlation: corrQuality,
                                            advicePositive: "High quality sleep increases score.",
                                            adviceNegative: "Low quality sleep decreases score. Improve environment and bedtime routine.")
                            
                            // 8 actionable tips
                            VStack(alignment: .leading, spacing: 4) {
                                Text("Actionable Sleep Tips:")
                                    .font(.headline)
                                ForEach(aiInsights, id: \.self) { tip in
                                    Text("• \(tip)")
                                        .font(.subheadline)
                                        .foregroundColor(.gray)
                                }
                            }
                            
                            Text("Estimated Sleep Score Improvement if applied recommendations: \(String(format: "%.0f", predictedScoreIncrease))")
                                .font(.headline)
                                .foregroundColor(.purple)
                        }
                        .padding()
                        .background(Color.white)
                        .cornerRadius(12)
                        .shadow(color: .gray.opacity(0.2), radius: 4, y: 2)
                        .padding(.top, 20)
                    }
                }
            }
            .padding()
        }
        .navigationTitle("Sleep Trends")
        .background(Color(.systemGray6).ignoresSafeArea())
    }
    
    // MARK: - Legend
    @ViewBuilder
    func legendView() -> some View {
        HStack(spacing: 20) {
            legendCircle(color: .blue, label: "Duration")
            legendCircle(color: .purple, label: "Consistency")
            legendCircle(color: .red, label: "Interruptions")
            legendCircle(color: .green, label: "Quality")
        }
        .padding(.horizontal)
    }
    
    @ViewBuilder
    func legendCircle(color: Color, label: String) -> some View {
        HStack(spacing: 4) {
            Circle()
                .fill(color)
                .frame(width: 12, height: 12)
            Text(label)
                .font(.subheadline)
                .foregroundColor(.gray)
        }
    }
    
    // MARK: - Sleep Card
    @ViewBuilder
    func sleepCard(for entry: SleepEntry) -> some View {
        VStack(alignment: .leading, spacing: 10) {
            VStack(alignment: .leading, spacing: 2) {
                Text(entry.bedtime, style: .date)
                    .font(.headline)
                Text("\(entry.bedtime, style: .time) → \(entry.wakeTime, style: .time)")
                    .font(.subheadline)
                    .foregroundColor(.gray)
                Text("Interruptions: \(entry.interruptions)")
                    .font(.subheadline)
                    .foregroundColor(.gray)
            }
            
            HStack(spacing: 0) {
                Rectangle().fill(Color.blue).frame(width: CGFloat(entry.durationScore), height: 20)
                Rectangle().fill(Color.purple).frame(width: CGFloat(entry.consistencyScore), height: 20)
                Rectangle().fill(Color.red).frame(width: CGFloat(entry.interruptionScore), height: 20)
                Rectangle().fill(Color.green).frame(width: CGFloat(entry.qualityScore), height: 20)
            }
            .cornerRadius(6)
            .overlay(RoundedRectangle(cornerRadius: 6).stroke(Color.gray.opacity(0.2), lineWidth: 1))
            
            Text("Sleep Score: \(entry.score)")
                .font(.headline)
                .foregroundColor(scoreColor(for: entry.score))
        }
        .padding()
        .background(Color.white)
        .cornerRadius(12)
        .shadow(color: .gray.opacity(0.2), radius: 4, y: 2)
    }
    
    func scoreColor(for score: Int) -> Color {
        switch score {
        case 0..<60: return .red
        case 60..<80: return .orange
        default: return .green
        }
    }
    
    // MARK: - Step View
    @ViewBuilder
    func analyticsStepView() -> some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Step \(currentStep + 1)/5: Calculating...")
                .bold()
            ProgressView(value: Double(currentStep), total: 5)
            
            switch currentStep {
            case 0:
                Text("Fetching sleep data (\(entries.count) entries)")
            case 1:
                Text("Calculating Duration vs Score correlation...")
            case 2:
                Text("Calculating Interruptions vs Score correlation...")
            case 3:
                Text("Calculating Quality vs Score correlation...")
            case 4:
                Text("Predicting potential score improvement...")
            default:
                EmptyView()
            }
        }
        .padding()
        .background(Color.white)
        .cornerRadius(12)
        .shadow(radius: 4)
    }
    
    // MARK: - Correlation View
    @ViewBuilder
    func correlationView(label: String, correlation: Double, advicePositive: String, adviceNegative: String) -> some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(label).font(.subheadline).foregroundColor(.gray)
            Text("Correlation: \(String(format: "%.2f", correlation))").font(.body)
            if correlation > 0.3 {
                Text(advicePositive)
            } else if correlation < -0.3 {
                Text(adviceNegative)
            } else {
                Text("No significant correlation found.")
            }
        }
        .padding(6)
        .background(Color(.systemGray6))
        .cornerRadius(8)
    }
    
    // MARK: - Run Analytics
    func runAnalytics() {
        guard !entries.isEmpty else { return }
        isRunningAnalytics = true
        currentStep = 0
        showResults = false
        
        DispatchQueue.global(qos: .userInitiated).async {
            // Step 1: Fetch entries
            sleep(1)
            DispatchQueue.main.async { currentStep = 1 }
            
            // Step 2: Duration correlation
            sleep(1)
            let durations = entries.map { $0.wakeTime.timeIntervalSince($0.bedtime)/3600 }
            let scores = entries.map { Double($0.score) }
            let corrDur = pearsonCorrelation(durations, scores) ?? 0
            DispatchQueue.main.async { corrDuration = corrDur; currentStep = 2 }
            
            // Step 3: Interruptions correlation
            sleep(1)
            let interruptions = entries.map { Double($0.interruptions) }
            let corrInt = pearsonCorrelation(interruptions, scores) ?? 0
            DispatchQueue.main.async { corrInterruptions = corrInt; currentStep = 3 }
            
            // Step 4: Quality correlation
            sleep(1)
            let qualities = entries.map { $0.qualityScore }
            let corrQual = pearsonCorrelation(qualities, scores) ?? 0
            DispatchQueue.main.async { corrQuality = corrQual; currentStep = 4 }
            
            // Step 5: Predict score improvement
            sleep(1)
            let predicted = analyzer.predictScore(entries: entries, duration: 8.0) ?? 0
            let avgScore = scores.reduce(0, +) / Double(scores.count)
            let predictedIncrease = predicted - avgScore
            DispatchQueue.main.async {
                predictedScoreIncrease = predictedIncrease
                currentStep = 5
                isRunningAnalytics = false
                aiInsights = generateSleepTips()
                showResults = true
            }
        }
    }
    
    // MARK: - Pearson Correlation
    func pearsonCorrelation(_ x: [Double], _ y: [Double]) -> Double? {
        guard x.count == y.count && x.count > 1 else { return nil }
        let meanX = x.reduce(0,+)/Double(x.count)
        let meanY = y.reduce(0,+)/Double(y.count)
        let numerator = zip(x,y).map { ($0-meanX)*($1-meanY) }.reduce(0,+)
        let denominator = sqrt(x.map { pow($0-meanX,2) }.reduce(0,+)) * sqrt(y.map { pow($0-meanY,2) }.reduce(0,+))
        return denominator != 0 ? numerator/denominator : nil
    }
    
    // MARK: - Generate Sleep Tips
    // MARK: - Generate Sleep Tips
    func generateSleepTips() -> [String] {
        var tips: [String] = []

        // Duration correlation
        if corrDuration > 0.3 {
            tips.append("Sleep at least 8 hours nightly to improve overall score.")
            tips.append("Keep a consistent bedtime to maximize duration benefits.")
        } else if corrDuration < -0.3 {
            tips.append("Avoid going to bed late—short sleep lowers your score.")
            tips.append("Reduce evening screen time to increase sleep duration.")
        }

        // Interruptions correlation
        if corrInterruptions < -0.3 {
            tips.append("Use earplugs or white noise to minimize sleep interruptions.")
            tips.append("Keep your bedroom quiet, dark, and cool for better rest.")
        } else if corrInterruptions > 0.3 {
            tips.append("Track interruptions to understand their effect on your score.")
        }

        // Quality correlation
        if corrQuality > 0.3 {
            tips.append("Invest in comfortable bedding to enhance sleep quality.")
            tips.append("Avoid caffeine and heavy meals 2–3 hours before bed.")
        } else if corrQuality < -0.3 {
            tips.append("Limit blue light exposure before bedtime to improve quality.")
            tips.append("Establish a relaxing pre-sleep routine for better rest.")
        }

        // Ensure exactly 8 tips, fill in if needed
        let uniqueTips = Array(Set(tips)) // remove accidental duplicates
        if uniqueTips.count < 8 {
            let fillerTips = [
                "Maintain consistent wake-up times for better sleep rhythm.",
                "Stay physically active during the day to enhance nighttime sleep.",
                "Avoid napping late in the afternoon to improve nighttime rest.",
                "Keep a sleep journal to track patterns and improvements."
            ]
            tips.append(contentsOf: fillerTips.prefix(8 - uniqueTips.count))
        }

        return Array(tips.prefix(8))
    }

}

#Preview {
    SleepTrendView()
        .id(UUID()) // Forces a fresh view every preview reload
}
