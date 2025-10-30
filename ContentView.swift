import SwiftUI
import Charts

struct ContentView: View {
    // MARK: - User Inputs
    @State private var sleepDate = Date()
    @State private var bedtime = Date()
    @State private var wakeTime = Date()
    @State private var interruptions = 0
    @State private var quality = 3.0
    @State private var goalTime = Date() // NEW: user goal wake time
    
    // MARK: - Results
    @State private var sleepScore: Int? = nil
    @State private var insight: String = ""
    
    var body: some View {
        NavigationView {
            ScrollView {
                VStack(spacing: 16) {
                    
                    // Goal Time
                    inputCard(title: "Your Target Wake Time") {
                        DatePicker("", selection: $goalTime, displayedComponents: [.hourAndMinute])
                            .labelsHidden()
                            .frame(maxWidth: .infinity)
                    }
                    
                    // Sleep Date
                    inputCard(title: "Date of Sleep") {
                        DatePicker("", selection: $sleepDate, displayedComponents: [.date])
                            .labelsHidden()
                            .frame(maxWidth: .infinity)
                    }
                    
                    // Bedtime
                    inputCard(title: "When did you go to bed?") {
                        DatePicker("", selection: $bedtime, displayedComponents: [.hourAndMinute])
                            .labelsHidden()
                            .frame(maxWidth: .infinity)
                    }
                    
                    // Wake Time
                    inputCard(title: "When did you wake up?") {
                        DatePicker("", selection: $wakeTime, displayedComponents: [.hourAndMinute])
                            .labelsHidden()
                            .frame(maxWidth: .infinity)
                    }
                    
                    // Interruptions
                    inputCard(title: "Number of interruptions") {
                        Stepper("\(interruptions)", value: $interruptions, in: 0...10)
                            .frame(maxWidth: .infinity)
                    }
                    
                    // Sleep Quality
                    inputCard(title: "Rate your sleep quality (1–5)") {
                        VStack {
                            Slider(value: $quality, in: 1...5, step: 1)
                                .tint(.purple)
                            Text("Quality: \(Int(quality))")
                                .font(.subheadline)
                                .foregroundColor(.secondary)
                        }
                        .frame(maxWidth: .infinity)
                    }
                    
                    // Analyze Button
                    Button(action: analyzeSleep) {
                        Text("Analyze Sleep")
                            .font(.headline)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color.blue)
                            .foregroundColor(.white)
                            .cornerRadius(12)
                    }
                    .padding(.horizontal)
                    
                    // Sleep Score Result
                    if let score = sleepScore {
                        resultCard(score: score)
                            .frame(maxWidth: .infinity)
                    }
                    
                    // Navigate to Trend View
                    NavigationLink(destination: SleepTrendView()) {
                        Text("View Sleep Trends 📊")
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color.purple)
                            .foregroundColor(.white)
                            .cornerRadius(12)
                    }
                    .padding(.horizontal)
                    .padding(.top, 10)
                    
                }
                .padding()
                .frame(maxWidth: .infinity)
            }
            .navigationTitle("Nightly Sleep Tracker")
            .background(Color(.systemGray6).ignoresSafeArea())
        }
    }
    
    // MARK: - Analyze Sleep
    func analyzeSleep() {
        let calendar = Calendar.current
        
        // Combine date with bedtime/wakeTime
        let bedtimeComponents = calendar.dateComponents([.hour, .minute], from: bedtime)
        let wakeComponents = calendar.dateComponents([.hour, .minute], from: wakeTime)
        
        guard let fullBedtime = calendar.date(bySettingHour: bedtimeComponents.hour ?? 0,
                                             minute: bedtimeComponents.minute ?? 0,
                                             second: 0,
                                             of: sleepDate),
              var fullWake = calendar.date(bySettingHour: wakeComponents.hour ?? 0,
                                           minute: wakeComponents.minute ?? 0,
                                           second: 0,
                                           of: sleepDate) else { return }
        
        if fullWake < fullBedtime {
            fullWake = calendar.date(byAdding: .day, value: 1, to: fullWake)!
        }
        
        // Duration
        let duration = fullWake.timeIntervalSince(fullBedtime) / 3600
        let goalHours = 8.0
        let durationScore = min((duration / goalHours) * 100, 100)
        
        // Consistency with goal time
        let goalComponents = calendar.dateComponents([.hour, .minute], from: goalTime)
        let goalHour = Double(goalComponents.hour ?? 8)
        let wakeHour = Double(calendar.component(.hour, from: fullWake))
        let consistencyDeviation = abs(goalHour - wakeHour)
        let consistencyScore = max(0, 100 - consistencyDeviation * 10)
        
        // Interruption score
        let interruptionScore = max(0, 100 - Double(interruptions) * 15)
        
        // Quality score
        let qualityScore = quality * 20
        
        // Total
        let totalScore = durationScore * 0.4 + consistencyScore * 0.2 + interruptionScore * 0.2 + qualityScore * 0.2
        sleepScore = Int(totalScore)
        
        // Insight
        insight = generateInsight(duration: duration, interruptions: interruptions, quality: quality, wakeHour: wakeHour, goalHour: goalHour)
        
        // Save
        let entry = SleepEntry(
            bedtime: fullBedtime,
            wakeTime: fullWake,
            interruptions: interruptions,
            score: Int(totalScore),
            durationScore: durationScore,
            consistencyScore: consistencyScore,
            interruptionScore: interruptionScore,
            qualityScore: qualityScore
        )
        SleepDataManager.shared.save(entry: entry)
    }
    
    func generateInsight(duration: Double, interruptions: Int, quality: Double, wakeHour: Double, goalHour: Double) -> String {
        if duration < 7 {
            return "You're sleeping only \(String(format: "%.1f", duration)) hours. Aim for at least 8."
        } else if interruptions >= 2 {
            return "Try reducing interruptions for better sleep."
        } else if abs(goalHour - wakeHour) >= 2 {
            return "Try waking up closer to your goal time."
        } else if quality <= 3 {
            return "Improve your sleep environment for better quality."
        } else {
            return "Excellent sleep! Keep it consistent!"
        }
    }
    
    func scoreColor(for score: Int) -> Color {
        switch score {
        case 0..<60: return .red
        case 60..<80: return .orange
        default: return .green
        }
    }
    
    // MARK: - UI Components
    @ViewBuilder
    func inputCard<Content: View>(title: String, @ViewBuilder content: () -> Content) -> some View {
        VStack(alignment: .center, spacing: 8) {
            Text(title)
                .font(.headline)
                .multilineTextAlignment(.center)
            content()
        }
        .padding()
        .frame(maxWidth: .infinity)
        .background(Color.white)
        .cornerRadius(12)
        .shadow(color: .gray.opacity(0.2), radius: 4, y: 2)
    }
    
    @ViewBuilder
    func resultCard(score: Int) -> some View {
        VStack(spacing: 10) {
            Text("Your Sleep Score: \(score)")
                .font(.title2)
                .fontWeight(.bold)
                .foregroundColor(scoreColor(for: score))
                .multilineTextAlignment(.center)
            
            Text(insight)
                .multilineTextAlignment(.center)
                .foregroundColor(.gray)
                .padding()
                .background(Color.white)
                .cornerRadius(12)
                .shadow(color: .gray.opacity(0.2), radius: 4, y: 2)
        }
        .padding(.horizontal)
        .frame(maxWidth: .infinity)
    }
}

#Preview {
    ContentView()
    .id(UUID()) // Forces a fresh view every preview reload

}
