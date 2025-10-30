//
//  DashboardView.swift
//  SlumberSense
//
//  Created by naren sara on 6/08/25.
//

import SwiftUI

struct DashboardView: View {
    @State private var selectedTab = 0 // 0 = Home tab

    var body: some View {
        TabView(selection: $selectedTab) {

            HomeView()
                .tabItem { Label("Home", systemImage: "bed.double.fill") }
                .tag(0) // Home first

            ContentView()
                .tabItem { Label("Add Entry", systemImage: "plus.circle") }
                .tag(1) // Add Entry second

            SleepTrendView()
                .tabItem { Label("Trends", systemImage: "waveform.path.ecg") }
                .tag(2) // Trends third

            DeepAnalysis()
                .tabItem { Label("Analysis", systemImage: "table") }
                .tag(3) // Analysis fourth

            RoomAnalyzerView()
                .tabItem { Label("Room Analysis", systemImage: "lightbulb") }
                .tag(4) // Room fifth

            ForumView()
                .tabItem { Label("Forum", systemImage: "list.dash") }
                .tag(5) // Forum last
        }
        .accentColor(.accentPurple)
    }
}


#Preview {
    DashboardView()
}
