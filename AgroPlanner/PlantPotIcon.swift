import SwiftUI

/// A decorative plant-in-pot illustration used in dashboard cards
struct PlantPotIcon: View {
    var size: CGFloat = 60

    var body: some View {
        ZStack {
            // Pot body
            RoundedRectangle(cornerRadius: size * 0.08)
                .fill(
                    LinearGradient(
                        colors: [Color(red: 0.72, green: 0.44, blue: 0.20),
                                 Color(red: 0.55, green: 0.30, blue: 0.10)],
                        startPoint: .top,
                        endPoint: .bottom
                    )
                )
                .frame(width: size * 0.55, height: size * 0.35)
                .offset(y: size * 0.18)

            // Pot rim
            Capsule()
                .fill(Color(red: 0.80, green: 0.52, blue: 0.22))
                .frame(width: size * 0.62, height: size * 0.10)
                .offset(y: size * 0.04)

            // Soil
            Ellipse()
                .fill(Color(red: 0.38, green: 0.22, blue: 0.08))
                .frame(width: size * 0.50, height: size * 0.10)
                .offset(y: size * 0.04)

            // Stem
            Rectangle()
                .fill(Color(red: 0.22, green: 0.58, blue: 0.18))
                .frame(width: size * 0.06, height: size * 0.28)
                .offset(y: -size * 0.10)

            // Left leaf
            Ellipse()
                .fill(
                    LinearGradient(
                        colors: [Color(red: 0.34, green: 0.72, blue: 0.25),
                                 Color(red: 0.18, green: 0.52, blue: 0.14)],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )
                .frame(width: size * 0.32, height: size * 0.20)
                .rotationEffect(.degrees(-35))
                .offset(x: -size * 0.15, y: -size * 0.18)

            // Right leaf
            Ellipse()
                .fill(
                    LinearGradient(
                        colors: [Color(red: 0.34, green: 0.72, blue: 0.25),
                                 Color(red: 0.18, green: 0.52, blue: 0.14)],
                        startPoint: .topTrailing,
                        endPoint: .bottomLeading
                    )
                )
                .frame(width: size * 0.32, height: size * 0.20)
                .rotationEffect(.degrees(35))
                .offset(x: size * 0.15, y: -size * 0.18)

            // Top leaf
            Ellipse()
                .fill(Color(red: 0.40, green: 0.78, blue: 0.28))
                .frame(width: size * 0.22, height: size * 0.32)
                .offset(y: -size * 0.28)
        }
        .frame(width: size, height: size)
    }
}

#Preview {
    HStack(spacing: 20) {
        PlantPotIcon(size: 50)
        PlantPotIcon(size: 70)
        PlantPotIcon(size: 90)
    }
    .padding()
    .background(Color.agroCardGreen)
}
