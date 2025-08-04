import SwiftUI

struct ElCortezLoadingOverlay: View {
    let progress: Double
    var progressPercentage: Int { Int(progress * 100) }
    var body: some View {
        ZStack {
            LinearGradient(
                gradient: Gradient(colors: [Color.purple.opacity(0.95), Color(hue: 0.75, saturation: 0.8, brightness: 0.7), Color.pink.opacity(0.85)]),
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            ).ignoresSafeArea()
            VStack(spacing: 40) {
                Spacer()
                ElCortezNeonLogo()
                Text("El Cortez Gaming")
                    .font(.system(size: 30, weight: .bold, design: .rounded))
                    .foregroundColor(.white)
                    .shadow(color: Color.purple.opacity(0.5), radius: 8, x: 0, y: 4)
                VStack(spacing: 24) {
                    Text("Loading...")
                        .font(.system(size: 22, weight: .semibold, design: .rounded))
                        .foregroundColor(.white.opacity(0.95))
                        .shadow(color: Color.purple.opacity(0.35), radius: 6, x: 0, y: 2)
                    ElCortezNeonProgressBar(value: progress)
                        .frame(height: 12)
                        .padding(.horizontal, 32)
                        .shadow(color: Color.pink.opacity(0.25), radius: 10, x: 0, y: 4)
                    Text("\(progressPercentage)%")
                        .font(.system(size: 20, weight: .medium, design: .rounded))
                        .foregroundColor(.white.opacity(0.85))
                        .shadow(color: Color.purple.opacity(0.25), radius: 4, x: 0, y: 2)
                }
                .padding()
                .background(
                    RoundedRectangle(cornerRadius: 24)
                        .fill(Color.white.opacity(0.08))
                        .shadow(color: Color.purple.opacity(0.18), radius: 24, x: 0, y: 12)
                )
                Spacer()
            }
            .frame(maxWidth: 420)
            .padding(.vertical, 50)
        }
    }
}

struct ElCortezNeonLogo: View {
    var body: some View {
        ZStack {
            ForEach(0..<6) { i in
                Hexagon()
                    .stroke(
                        LinearGradient(
                            gradient: Gradient(colors: [Color.purple.opacity(0.7), Color.pink.opacity(0.7)]),
                            startPoint: .top,
                            endPoint: .bottom
                        ),
                        lineWidth: CGFloat(12 - i * 2)
                    )
                    .frame(width: CGFloat(110 - i * 12), height: CGFloat(110 - i * 12))
                    .blur(radius: CGFloat(i) * 2)
                    .opacity(0.18 - Double(i) * 0.025)
            }
            Hexagon()
                .fill(LinearGradient(
                    gradient: Gradient(colors: [Color.purple, Color.pink]),
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                ))
                .frame(width: 64, height: 64)
                .shadow(color: Color.pink.opacity(0.6), radius: 12, x: 0, y: 0)
            Image(systemName: "bolt.fill")
                .font(.system(size: 28))
                .foregroundColor(.white)
                .shadow(color: Color.purple.opacity(0.8), radius: 6, x: 0, y: 0)
        }
    }
}

struct Hexagon: Shape {
    func path(in rect: CGRect) -> Path {
        let width = rect.size.width
        let height = rect.size.height
        let center = CGPoint(x: width / 2, y: height / 2)
        let radius = min(width, height) / 2
        var path = Path()
        for i in 0..<6 {
            let angle = Angle(degrees: Double(i) / 6 * 360 - 90)
            let pt = CGPoint(
                x: center.x + cos(CGFloat(angle.radians)) * radius,
                y: center.y + sin(CGFloat(angle.radians)) * radius
            )
            if i == 0 {
                path.move(to: pt)
            } else {
                path.addLine(to: pt)
            }
        }
        path.closeSubpath()
        return path
    }
}

struct ElCortezNeonProgressBar: View {
    let value: Double
    var body: some View {
        GeometryReader { geometry in
            ZStack(alignment: .leading) {
                Capsule()
                    .fill(Color.purple.opacity(0.22))
                Capsule()
                    .fill(LinearGradient(
                        gradient: Gradient(colors: [Color.purple, Color.pink]),
                        startPoint: .leading,
                        endPoint: .trailing
                    ))
                    .frame(width: CGFloat(value) * geometry.size.width)
                    .shadow(color: Color.pink.opacity(0.5), radius: 10, x: 0, y: 0)
                    .animation(.easeInOut(duration: 0.45), value: value)
            }
        }
    }
}

#Preview("Vertical") {
    ElCortezLoadingOverlay(progress: 0.75)
}

#Preview("Horizontal") {
    ElCortezLoadingOverlay(progress: 0.75)
        .previewInterfaceOrientation(.landscapeRight)
}

