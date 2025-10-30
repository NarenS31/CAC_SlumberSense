import SwiftUI

// MARK: - Option Struct
struct AnalysisOption {
    var key: String
    var value: String
}

// MARK: - Analysis Data
struct DeepAnalysisData {
    var ageOption: String = ""
    var bedTime: String = ""
    var wakeTime: String = ""
    var gender: String = ""
    var alcoholComments: String = "Avoid alcohol"
    var caffeineComments: String = "Avoid caffeine"
    var smokingComments: String = "Do not smoke"
    var bedtimeRecommendation: String = ""
    var sleepHoursRecommendation: String = ""
}

// MARK: - DeepAnalysis View
struct DeepAnalysis: View {
    @State private var ageIndex = 0
    @State private var bedIndex = 0
    @State private var wakeIndex = 0
    @State private var genderIndex = 0
    @State private var alcoholIndex = 0
    @State private var caffeineIndex = 0
    @State private var smokingIndex = 0
    
    @State private var analysis = DeepAnalysisData()
    @State private var showRecommendations = false
    
    // MARK: - Options
    let ageOptions = [
        AnalysisOption(key: "Newborn", value: "Newborn - 0 to 3 months"),
        AnalysisOption(key: "Infant", value: "Infant - 4 to 11 months"),
        AnalysisOption(key: "Toddler", value: "Toddler - 1 to 2"),
        AnalysisOption(key: "Preschool", value: "Preschool - 3 to 5"),
        AnalysisOption(key: "School Age", value: "School Age - 6 to 13"),
        AnalysisOption(key: "Teenager", value: "Teenager - 14 to 17"),
        AnalysisOption(key: "Young Adult", value: "Young Adult - 18 to 25"),
        AnalysisOption(key: "Adult", value: "Adult - 26 to 64"),
        AnalysisOption(key: "Older Adult", value: "Older Adult - 65+")
    ]
    
    let bedOptions = [
        AnalysisOption(key: "7", value: "7 pm"),
        AnalysisOption(key: "8", value: "8 pm"),
        AnalysisOption(key: "9", value: "9 pm"),
        AnalysisOption(key: "10", value: "10 pm"),
        AnalysisOption(key: "11", value: "11 pm")
    ]
    
    let wakeOptions = [
        AnalysisOption(key: "5", value: "5 am"),
        AnalysisOption(key: "6", value: "6 am"),
        AnalysisOption(key: "7", value: "7 am"),
        AnalysisOption(key: "8", value: "8 am"),
        AnalysisOption(key: "9", value: "9 am")
    ]
    
    let yesNoOptions = [
        AnalysisOption(key: "0", value: "No"),
        AnalysisOption(key: "1", value: "Yes")
    ]
    
    let alcoholOptions = [
        AnalysisOption(key: "0", value: "No"),
        AnalysisOption(key: "1", value: "1 serving"),
        AnalysisOption(key: "2", value: "2 servings"),
        AnalysisOption(key: "3", value: "3 servings")
    ]
    
    let genderOptions = [
        AnalysisOption(key: "0", value: "Male"),
        AnalysisOption(key: "1", value: "Female")
    ]
    
    // MARK: - Sleep Recommendation by Age
    func optimalSleepHours(for ageKey: String) -> Int {
        switch ageKey {
        case "Newborn": return 14
        case "Infant": return 12
        case "Toddler": return 11
        case "Preschool": return 10
        case "School Age": return 9
        case "Teenager": return 8
        case "Young Adult": return 8
        case "Adult": return 7
        case "Older Adult": return 7
        default: return 8
        }
    }
    
    func bedtimeMessage(bedIndex: Int, wakeIndex: Int, ageKey: String) -> String {
        let sleepNeeded = optimalSleepHours(for: ageKey)
        let bedHour = 19 + bedIndex // 7pm + index
        let wakeHour = 5 + wakeIndex // 5am + index
        var hoursSlept = wakeHour - bedHour
        if hoursSlept < 0 { hoursSlept += 24 }
        return hoursSlept >= sleepNeeded ?
            "Good! You're getting enough sleep." :
            "You should sleep \(sleepNeeded) hours. Try going to bed earlier!"
    }
    
    var body: some View {
        Form {
            Section(header: Text("Select Age")) {
                Picker("Age", selection: $ageIndex) {
                    ForEach(ageOptions.indices, id: \.self) { i in
                        Text(ageOptions[i].value)
                    }
                }
            }
            
            Section(header: Text("Select Bedtime")) {
                Picker("Bedtime", selection: $bedIndex) {
                    ForEach(bedOptions.indices, id: \.self) { i in
                        Text(bedOptions[i].value)
                    }
                }
            }
            
            Section(header: Text("Select Wake Up Time")) {
                Picker("Wake Up", selection: $wakeIndex) {
                    ForEach(wakeOptions.indices, id: \.self) { i in
                        Text(wakeOptions[i].value)
                    }
                }
            }
            
            Section(header: Text("Select Gender")) {
                Picker("Gender", selection: $genderIndex) {
                    ForEach(genderOptions.indices, id: \.self) { i in
                        Text(genderOptions[i].value)
                    }
                }
            }
            
            Section(header: Text("Alcohol Intake")) {
                Picker("Alcohol", selection: $alcoholIndex) {
                    ForEach(alcoholOptions.indices, id: \.self) { i in
                        Text(alcoholOptions[i].value)
                    }
                }
            }
            
            Section(header: Text("Caffeine Intake")) {
                Picker("Caffeine", selection: $caffeineIndex) {
                    ForEach(yesNoOptions.indices, id: \.self) { i in
                        Text(yesNoOptions[i].value)
                    }
                }
            }
            
            Section(header: Text("Smoking")) {
                Picker("Smoking", selection: $smokingIndex) {
                    ForEach(yesNoOptions.indices, id: \.self) { i in
                        Text(yesNoOptions[i].value)
                    }
                }
            }
            
            Button("Show Recommendations") {
                let ageKey = ageOptions[ageIndex].key
                analysis.ageOption = ageOptions[ageIndex].value
                analysis.bedTime = bedOptions[bedIndex].value
                analysis.wakeTime = wakeOptions[wakeIndex].value
                analysis.gender = genderOptions[genderIndex].value
                
                // Conditional warnings
                analysis.alcoholComments = alcoholIndex == 0 ? "No alcohol needed" : "Avoid alcohol"
                analysis.caffeineComments = caffeineIndex == 0 ? "No caffeine needed" : "Avoid caffeine"
                analysis.smokingComments = smokingIndex == 0 ? "No smoking needed" : "Do not smoke"
                
                // Sleep recommendation
                analysis.sleepHoursRecommendation = bedtimeMessage(bedIndex: bedIndex, wakeIndex: wakeIndex, ageKey: ageKey)
                
                showRecommendations = true
            }
            .frame(maxWidth: .infinity)
            .foregroundColor(.white)
            .padding()
            .buttonStyle(.borderedProminent)
            
            if showRecommendations {
                Section(header: Text("Your Personalized Recommendations")) {
                    Text("Age: \(analysis.ageOption)")
                    Text("Bedtime: \(analysis.bedTime)")
                    Text("Wake Up: \(analysis.wakeTime)")
                    Text("Gender: \(analysis.gender)")
                    Text("Sleep Advice: \(analysis.sleepHoursRecommendation)")
                    Text(analysis.alcoholComments)
                    Text(analysis.caffeineComments)
                    Text(analysis.smokingComments)
                }
                .foregroundColor(.blue)
            }
        }
        .navigationTitle("Deep Analysis")
    }
}

#Preview {
    DeepAnalysis()
}
