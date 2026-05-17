import SwiftUI

struct CelebrationView: View {
    @State private var animate = false

    var body: some View {
        GeometryReader { geometry in
            ZStack {
                // Stars
                ForEach(0..<20, id: \.self) { index in
                    Image(systemName: "star.fill")
                        .font(.system(size: CGFloat.random(in: 12...24)))
                        .foregroundColor(.yellow)
                        .offset(
                            x: CGFloat.random(in: -100...100),
                            y: animate ? CGFloat.random(in: -200...0) : 0
                        )
                        .opacity(animate ? 0 : 1)
                        .animation(
                            .easeOut(duration: Double.random(in: 0.5...1.5))
                            .delay(Double(index) * 0.05),
                            value: animate
                        )
                }

                // Hearts
                ForEach(0..<10, id: \.self) { index in
                    Image(systemName: "heart.fill")
                        .font(.system(size: CGFloat.random(in: 10...20)))
                        .foregroundColor(.pink)
                        .offset(
                            x: CGFloat.random(in: -80...80),
                            y: animate ? CGFloat.random(in: -150...0) : 0
                        )
                        .opacity(animate ? 0 : 1)
                        .animation(
                            .easeOut(duration: Double.random(in: 0.5...1.5))
                            .delay(Double(index) * 0.08),
                            value: animate
                        )
                }

                // "太棒啦!" text
                Text("太棒啦! 🎉")
                    .font(.system(size: 36, weight: .bold))
                    .foregroundColor(.pink)
                    .scaleEffect(animate ? 1.0 : 0.5)
                    .opacity(animate ? 1.0 : 0)
                    .animation(.spring(response: 0.5, dampingFraction: 0.6), value: animate)
            }
        }
        .onAppear {
            withAnimation {
                animate = true
            }
        }
    }
}

#Preview {
    CelebrationView()
        .frame(height: 300)
}