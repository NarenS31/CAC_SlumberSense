import SwiftUI

struct InfoAboutView: View {
    var body: some View {
        NavigationStack {
            ZStack {
                LinearGradient(colors: [Color(.systemGray6), Color.white],
                               startPoint: .top,
                               endPoint: .bottom)
                    .ignoresSafeArea()

                ScrollView(.vertical, showsIndicators: false) {
                    VStack(spacing: 30) {

                        // App Icon
                        Image(systemName: "moon.zzz.fill")
                            .resizable()
                            .aspectRatio(contentMode: .fit)
                            .frame(width: 140, height: 140)
                            .foregroundColor(.accentPurple)
                            .shadow(color: Color.accentPurple.opacity(0.3), radius: 10)

                        // Title
                        Text("Welcome to SlumberSense")
                            .font(.system(size: 28, weight: .bold))
                            .foregroundColor(.accentPurple)

                        // Subtitle
                        Text("Your personalized sleep health companion.")
                            .font(.system(size: 16, weight: .medium))
                            .foregroundColor(.gray)
                            .multilineTextAlignment(.center)
                            .padding(.horizontal)

                        // MARK: - About Info Section
                        VStack(alignment: .leading, spacing: 12) {
                            Text("Welcome, User!")
                                .font(.system(size: 24, weight: .bold))
                                .foregroundColor(.accentPurple)

                            Text("Welcome to SlumberSense, your app for improving sleep.")
                                .foregroundColor(.gray)

                            Text("About 1 in 3 adults in the United States reported not getting enough rest or sleep every day.")
                                .foregroundColor(.gray)

                            Text("Estimated 50 to 70 million Americans have chronic, or ongoing, sleep disorders.")
                                .foregroundColor(.gray)

                            Text("Click the buttons below to access different parts of your app!")
                                .foregroundColor(.gray)
                        }
                        .padding()
                        .background(
                            RoundedRectangle(cornerRadius: 16)
                                .fill(Color.white)
                                .shadow(color: Color.gray.opacity(0.2), radius: 6, x: 0, y: 4)
                        )
                        .padding(.horizontal)

                        // MARK: - Feature Cards as Navigation Links
                        VStack(spacing: 20) {
                            NavigationLink(destination: RoomAnalyzerView()) {
                                featureCard(
                                    title: "Analyze Your Room",
                                    description: "See how your rooms or various other rooms can be improved for better sleep."
                                )
                            }
                            .buttonStyle(PlainButtonStyle())

                            NavigationLink(destination: DeepAnalysis()) {
                                featureCard(
                                    title: "Deep Analysis",
                                    description: "Dive deeper into your lifestyle — habits like caffeine and your age — for personalized insights and recommendations."
                                )
                            }
                            .buttonStyle(PlainButtonStyle())

                            NavigationLink(destination: SleepTrendView()) {
                                featureCard(
                                    title: "Tracking & Trends",
                                    description: "Track your sleep data and view improvement trends over time to see how your new habits are helping you sleep better."
                                )
                            }
                            .buttonStyle(PlainButtonStyle())
                        }
                        .padding(.horizontal)

                        // Primary Action Button → DashboardView
                        NavigationLink(destination: DashboardView()) {
                            Text("I'm Ready!")
                                .fontWeight(.semibold)
                                .frame(maxWidth: .infinity)
                                .padding()
                                .background(
                                    LinearGradient(colors: [.accentPurple, .accentPurple.opacity(0.85)],
                                                   startPoint: .leading,
                                                   endPoint: .trailing)
                                )
                                .foregroundColor(.white)
                                .cornerRadius(16)
                                .shadow(color: Color.accentPurple.opacity(0.3), radius: 6, x: 0, y: 4)
                        }
                        .padding(.horizontal)
                        .padding(.top, 10)
                        .padding(.bottom, 30)
                    }
                    .padding(.top, 30)
                }
            }
        }
        .preferredColorScheme(.light)
    }

    // MARK: - Feature Card Helper
    func featureCard(title: String, description: String) -> some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(title)
                .font(.system(size: 18, weight: .semibold))
                .foregroundColor(.accentPurple)

            Text(description)
                .font(.subheadline)
                .foregroundColor(.gray)
                .multilineTextAlignment(.leading)
        }
        .padding()
        .background(
            RoundedRectangle(cornerRadius: 14)
                .fill(Color.white)
                .shadow(color: Color.gray.opacity(0.2), radius: 4, x: 0, y: 2)
        )
        .frame(maxWidth: .infinity, alignment: .leading)
    }
}

#Preview {
    InfoAboutView()
}
