import SwiftUI

struct HomeView: View {
    @StateObject private var viewModel = LearningViewModel()

    var body: some View {
        NavigationStack {
            ZStack {
                // Background
                LinearGradient(
                    colors: [Color.pink.opacity(0.3), Color.purple.opacity(0.3)],
                    startPoint: .top,
                    endPoint: .bottom
                )
                .ignoresSafeArea()

                VStack(spacing: 40) {
                    // Title
                    Text("数学小动物")
                        .font(.system(size: 40, weight: .bold))
                        .foregroundColor(.primary)

                    // Character family
                    HStack(spacing: 20) {
                        CharacterView(character: .rabbit, size: 100)
                        CharacterView(character: .bear, size: 100)
                        CharacterView(character: .cat, size: 100)
                    }

                    // Welcome message
                    Text("欢迎来到数学王国！")
                        .font(.title2)
                        .foregroundColor(.secondary)

                    Spacer()

                    // Start button
                    NavigationLink(destination: LearningView(viewModel: viewModel)) {
                        Text("开始学习")
                            .font(.system(size: 28, weight: .bold))
                            .foregroundColor(.white)
                            .frame(width: 200, height: 70)
                            .background(
                                LinearGradient(
                                    colors: [.pink, .purple],
                                    startPoint: .leading,
                                    endPoint: .trailing
                                )
                            )
                            .cornerRadius(35)
                            .shadow(color: .pink.opacity(0.4), radius: 8, x: 0, y: 4)
                    }

                    // Progress indicator
                    HStack {
                        Image(systemName: "star.fill")
                            .foregroundColor(.yellow)
                        Text("Level \(viewModel.progress.currentLevel.rawValue)")
                            .font(.headline)
                    }
                    .padding(.top, 20)

                    Spacer()
                }
                .padding()
            }
        }
    }
}

#Preview {
    HomeView()
}