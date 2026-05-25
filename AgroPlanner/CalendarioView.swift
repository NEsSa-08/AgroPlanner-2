import SwiftUI

struct CalendarioView: View {
    @EnvironmentObject var appState: AppState
    @State private var modo: Modo = .siembra

    enum Modo { case siembra, cosecha }

    private let meses = ["Enero","Febrero","Marzo","Abril","Mayo","Junio",
                         "Julio","Agosto","Septiembre","Octubre","Noviembre","Diciembre"]

    var body: some View {
        VStack(spacing: 0) {
            // Toggle segmented control
            HStack(spacing: 0) {
                modeButton(title: "Siembra de cultivos",  mode: .siembra)
                modeButton(title: "Cosecha de cultivos",  mode: .cosecha)
            }
            .padding(.horizontal, 14).padding(.vertical, 10)
            .background(Color.agroGreenBg)

            Divider().background(Color.agroGreen.opacity(0.2))

            ScrollView {
                VStack(spacing: 14) {
                    ForEach(1...12, id: \.self) { mes in
                        let cultivos = modo == .siembra
                            ? appState.cultivosParaSiembra(mes: mes)
                            : appState.cultivosParaCosecha(mes: mes)
                        if !cultivos.isEmpty {
                            MonthCalendarCard(
                                mes: meses[mes - 1],
                                modo: modo == .siembra ? "Siembra" : "Cosecha",
                                cultivos: cultivos
                            )
                        }
                    }
                    // Empty year state
                    if (1...12).allSatisfy({ mes in
                        let c = modo == .siembra
                            ? appState.cultivosParaSiembra(mes: mes)
                            : appState.cultivosParaCosecha(mes: mes)
                        return c.isEmpty
                    }) {
                        EmptyStateView(
                            emoji: "📅",
                            title: "Sin datos de \(modo == .siembra ? "siembra" : "cosecha")",
                            subtitle: "Agrega cultivos con meses asignados para verlos aquí."
                        )
                    }
                }
                .padding(.horizontal, 14).padding(.vertical, 16)
            }
        }
    }

    @ViewBuilder
    private func modeButton(title: String, mode: Modo) -> some View {
        let sel = modo == mode
        Button(action: { withAnimation(.spring(response: 0.3)) { modo = mode } }) {
            Text(title)
                .font(.system(size: 13, weight: .semibold))
                .foregroundColor(sel ? .white : .agroGreenDark)
                .frame(maxWidth: .infinity)
                .padding(.vertical, 10)
                .background(
                    RoundedRectangle(cornerRadius: 8)
                        .fill(sel ? Color.agroGreenDark : Color.white.opacity(0.7))
                )
        }
        .buttonStyle(.plain)
        .animation(.spring(response: 0.3), value: modo)
    }
}

// MARK: - MonthCalendarCard
struct MonthCalendarCard: View {
    let mes: String
    let modo: String
    let cultivos: [Cultivo]

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text("\(modo) en \(mes) :")
                .font(.system(size: 15, weight: .bold))
                .foregroundColor(.agroTextDark)

            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 14) {
                    ForEach(cultivos) { c in
                        VStack(spacing: 4) {
                            Text(c.emoji).font(.system(size: 46))
                            Text(c.nombre)
                                .font(.system(size: 9, weight: .semibold))
                                .foregroundColor(.gray)
                                .multilineTextAlignment(.center)
                                .frame(maxWidth: 54)
                                .lineLimit(2)
                        }
                        .frame(width: 60)
                    }
                }
                .padding(.horizontal, 4)
            }
        }
        .padding(14)
        .background(
            RoundedRectangle(cornerRadius: 14)
                .fill(Color(red: 1.0, green: 0.94, blue: 0.78))
                .shadow(color: Color.black.opacity(0.06), radius: 4, x: 0, y: 2)
        )
    }
}
