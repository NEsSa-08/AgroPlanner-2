import SwiftUI

struct DashboardCardView: View {
    let card: DashboardCard
    let onTap: () -> Void

    var body: some View {
        Button(action: onTap) {
            VStack(spacing: 8) {
                ZStack {
                    RoundedRectangle(cornerRadius: 14)
                        .fill(
                            LinearGradient(
                                colors: [
                                    Color.agroCardGreen,
                                    Color.agroGreenDark.opacity(0.85)
                                ],
                                startPoint: .topLeading,
                                endPoint: .bottomTrailing
                            )
                        )
                        .shadow(color: Color.agroGreenDark.opacity(0.30), radius: 6, x: 0, y: 4)

                    VStack(spacing: 6) {
                        // Círculo blanco translúcido de fondo para el icono
                        ZStack {
                            Circle()
                                .fill(Color.white.opacity(0.22))
                                .frame(width: 52, height: 52)
                            Image(systemName: card.iconName)
                                .resizable()
                                .scaledToFit()
                                .frame(width: 26, height: 26)
                                .foregroundColor(.white)
                        }
                    }
                }
                .frame(height: 90)

                Text(card.title)
                    .font(.system(size: 11, weight: .black))
                    .tracking(0.8)
                    .foregroundColor(.agroTextDark)
                    .multilineTextAlignment(.center)
                    .lineLimit(2)
            }
        }
        .buttonStyle(.plain)
    }
}
