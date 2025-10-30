//
//  HomeView.swift
//  SlumberSense
//

import SwiftUI

struct HomeView: View {
    // Sample sleep data
    let hoursSlept: Double = 7.5
    let sleepStart: String = "11:00 PM"
    let wakeUp: String = "6:30 AM"
    let interruptions: Int = 2

    var body: some View {
        NavigationStack {
            ZStack {
                // Gradient background
                LinearGradient(colors: [.white, Color(.systemGray6)], startPoint: .top, endPoint: .bottom)
                    .ignoresSafeArea()

                ScrollView {
                    VStack(alignment: .leading, spacing: 25) {
                        
                        // Greeting + Sleep Analysis button
                        VStack(alignment: .leading, spacing: 10) {
                            Text("Good Morning!")
                                .font(.system(size: 32, weight: .bold))
                                .foregroundColor(.accentPurple)
                            
                            Text("Here's your sleep summary from last night")
                                .font(.subheadline)
                                .foregroundColor(.gray)
                            
                            NavigationLink(destination: DeepAnalysis()) {
                                Text("Take Sleep Analysis")
                                    .font(.headline)
                                    .frame(maxWidth: .infinity)
                                    .padding()
                                    .background(
                                        LinearGradient(colors: [.accentPurple, .accentPurple.opacity(0.8)],
                                                       startPoint: .leading,
                                                       endPoint: .trailing)
                                    )
                                    .foregroundColor(.white)
                                    .cornerRadius(15)
                                    .shadow(color: .accentPurple.opacity(0.4), radius: 6, x: 0, y: 4)
                            }
                            .padding(.top, 10)
                        }
                        .padding(.horizontal)

                        // Cards Grid
                        VStack(spacing: 20) {
                            HStack(spacing: 20) {
                                LargeCard(title: "Hours Slept", value: "\(hoursSlept) hrs")
                                SmallCard(title: "Interruptions", value: "\(interruptions)")
                            }

                            HStack(spacing: 20) {
                                SmallCard(title: "Sleep Time", value: sleepStart)
                                SmallCard(title: "Wake Up", value: wakeUp)
                            }
                        }
                        .padding(.horizontal)
                    }
                    .padding(.top, 30)
                }
            }
        }
    }
}

// MARK: - Large Card
struct LargeCard: View {
    let title: String
    let value: String

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text(title)
                .font(.headline)
                .foregroundColor(.gray)
            
            Text(value)
                .font(.title)
                .bold()
                .foregroundColor(.black)
            
            Spacer()
            
            Image(systemName: "moon.stars.fill")
                .foregroundColor(.accentPurple.opacity(0.7))
        }
        .padding()
        .frame(width: 180, height: 180)
        .background(Color.white)
        .cornerRadius(25)
        .shadow(color: Color.gray.opacity(0.25), radius: 8, x: 0, y: 4)
    }
}

// MARK: - Small Card
struct SmallCard: View {
    let title: String
    let value: String

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(title)
                .font(.subheadline)
                .foregroundColor(.gray)
            
            Text(value)
                .font(.title2)
                .bold()
                .foregroundColor(.black)
            
            Spacer()
            
            Image(systemName: "moon.fill")
                .foregroundColor(.accentPurple.opacity(0.7))
        }
        .padding()
        .frame(width: 120, height: 120)
        .background(Color.white)
        .cornerRadius(20)
        .shadow(color: Color.gray.opacity(0.2), radius: 6, x: 0, y: 3)
    }
}


struct PreviewWrapper: View {
    var body: some View {
        HomeView()
            .id(UUID()) // Forces a fresh view each preview
    }
}

struct HomeView_Previews: PreviewProvider {
    static var previews: some View {
        PreviewWrapper()
            .environment(\.colorScheme, .light)
            .previewDisplayName("Fresh Preview")
    }
}
