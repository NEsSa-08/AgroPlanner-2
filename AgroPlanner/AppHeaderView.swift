import SwiftUI

struct AppHeaderView: View {
    @Binding var isSidebarOpen: Bool
    @Binding var selectedSection: AgroSection

    var body: some View {
        HStack(spacing: 0) {
            // Hamburger + Logo
            HStack(spacing: 10) {
                Button(action: {
                    withAnimation(.spring(response: 0.35, dampingFraction: 0.82)) {
                        isSidebarOpen.toggle()
                    }
                }) {
                    Image(systemName: "line.3.horizontal")
                        .font(.system(size: 20, weight: .semibold))
                        .foregroundColor(.white)
                        .frame(width: 36, height: 36)
                }

                ZStack {
                    Circle()
                        .fill(Color.white.opacity(0.20))
                        .frame(width: 36, height: 36)
                    Image("agroplanner_logo")
                        .resizable().scaledToFit()
                        .frame(width: 34, height: 34)
                        .clipShape(Circle())
                        .font(.system(size: 18))
                        .foregroundColor(Color.agroYellow)
                }

                Text("AgroPlanner")
                    .font(.system(size: 22, weight: .black))
                    .foregroundColor(.white)
                    .tracking(0.5)
            }

            Spacer()

            // Home button — navega al inicio
            Button(action: {
                withAnimation(.spring(response: 0.3)) {
                    selectedSection = .inicio
                    if isSidebarOpen {
                        isSidebarOpen = false
                    }
                }
            }) {
                ZStack {
                    RoundedRectangle(cornerRadius: 8)
                        .fill(Color(red: 0.75, green: 0.15, blue: 0.10))
                        .frame(width: 40, height: 40)
                    Image(systemName: "house.fill")
                        .font(.system(size: 18))
                        .foregroundColor(.white)
                }
            }
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 12)
        .background(
            LinearGradient(
                colors: [Color.agroGreen, Color.agroGreenDark],
                startPoint: .leading,
                endPoint: .trailing
            )
            .shadow(color: Color.agroGreenDark.opacity(0.40), radius: 6, x: 0, y: 3)
        )
    }
}
