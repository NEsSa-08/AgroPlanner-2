import SwiftUI
import Charts

struct HomeView: View {
    @Binding var selectedSection: AgroSection
    @EnvironmentObject var appState: AppState

    private let cards: [DashboardCard] = [
        DashboardCard(title: "CULTIVOS",      iconName: "leaf.fill",              color: .agroCardGreen, section: .cultivos),
        DashboardCard(title: "FERTILIZANTES", iconName: "flask.fill",             color: .agroCardGreen, section: .fertilizante),
        DashboardCard(title: "PESTICIDAS",    iconName: "shield.lefthalf.filled", color: .agroCardGreen, section: .pesticidas),
        DashboardCard(title: "CALENDARIO",    iconName: "calendar",               color: .agroCardGreen, section: .calendario),
        DashboardCard(title: "DIARIO",        iconName: "book.fill",              color: .agroCardGreen, section: .diario),
        DashboardCard(title: "MI CULTIVO",    iconName: "tree.fill",              color: .agroCardGreen, section: .miCultivo),
    ]

    // Colores por tipo de cultivo
    private let tipoColores: [TipoCultivo: Color] = [
        .flor:     Color(red: 0.92, green: 0.40, blue: 0.70),
        .fruto:    Color(red: 0.96, green: 0.60, blue: 0.15),
        .verdura:  Color(red: 0.30, green: 0.70, blue: 0.28),
        .hongo:    Color(red: 0.60, green: 0.38, blue: 0.20),
        .cereal:   Color(red: 0.95, green: 0.82, blue: 0.10),
        .legumbre: Color(red: 0.55, green: 0.35, blue: 0.75),
    ]

    // Colores por estación
    private let estacionColores: [Estacion: Color] = [
        .primavera: Color(red: 0.42, green: 0.78, blue: 0.30),
        .verano:    Color(red: 0.95, green: 0.60, blue: 0.10),
        .otono:     Color(red: 0.80, green: 0.35, blue: 0.12),
        .invierno:  Color(red: 0.35, green: 0.60, blue: 0.90),
    ]

    // Nombres cortos de meses
    private let mesesCortos = ["E","F","M","A","M","J","J","A","S","O","N","D"]

    var body: some View {
        ScrollView(.vertical, showsIndicators: false) {
            VStack(alignment: .leading, spacing: 20) {

                // ── Bienvenida ─────────────────────────────────────────────
                if appState.isLoggedIn {
                    HStack(spacing: 10) {
                        ZStack {
                            Circle().fill(Color.agroGreenBg).frame(width: 42, height: 42)
                            Text(String(appState.userName.prefix(1)).uppercased())
                                .font(.system(size: 18, weight: .black))
                                .foregroundColor(.agroGreenDark)
                        }
                        VStack(alignment: .leading, spacing: 2) {
                            Text("¡Bienvenido, \(appState.userName)! 🌱")
                                .font(.system(size: 15, weight: .bold))
                                .foregroundColor(.agroTextDark)
                            Text("Tienes \(appState.cultivos.count) cultivos en tu base de datos")
                                .font(.system(size: 12))
                                .foregroundColor(.gray)
                        }
                        Spacer()
                    }
                    .padding(14)
                    .background(RoundedRectangle(cornerRadius: 14).fill(Color.white.opacity(0.8))
                        .shadow(color: Color.agroGreenDark.opacity(0.07), radius: 6, x: 0, y: 2))
                }

                // ── Card Grid ──────────────────────────────────────────────
                LazyVGrid(
                    columns: [GridItem(.flexible(), spacing: 14),
                              GridItem(.flexible(), spacing: 14),
                              GridItem(.flexible(), spacing: 14)],
                    spacing: 14
                ) {
                    ForEach(cards) { card in
                        DashboardCardView(card: card) {
                            withAnimation(.spring(response: 0.3)) { selectedSection = card.section }
                        }
                    }
                }

             
                

                // ── Gráfica 2: Siembra por mes (Barras) ──────────────────
                chartCard(title: "Cultivos para sembrar por mes") {
                    let data = appState.cultivosPorMes
                    Chart(data, id: \.mes) { item in
                        BarMark(
                            x: .value("Mes", mesesCortos[item.mes - 1]),
                            y: .value("Cultivos", item.count)
                        )
                        .foregroundStyle(
                            LinearGradient(
                                colors: [Color.agroGreen, Color.agroGreenDark],
                                startPoint: .bottom, endPoint: .top
                            )
                        )
                        .cornerRadius(4)
                    }
                    .chartYAxis {
                        AxisMarks(position: .leading, values: .automatic(desiredCount: 5)) { v in
                            AxisGridLine(stroke: StrokeStyle(lineWidth: 0.5, dash: [3]))
                                .foregroundStyle(Color.gray.opacity(0.25))
                            AxisValueLabel()
                                .font(.system(size: 10))
                                .foregroundStyle(Color.gray)
                        }
                    }
                    .chartXAxis {
                        AxisMarks { v in
                            AxisValueLabel()
                                .font(.system(size: 10))
                                .foregroundStyle(Color.agroTextDark.opacity(0.7))
                        }
                    }
                    .frame(height: 140)
                }

                
                // ── Gráfica 4: Top cultivos más rápidos (barras horiz.) ───
                chartCard(title: " Cultivos más rápidos de cosechar") {
                    let top = appState.cultivos
                        .sorted { diasNormalizados($0) < diasNormalizados($1) }
                        .prefix(6)

                    Chart(Array(top), id: \.id) { cultivo in
                        BarMark(
                            x: .value("Días", diasNormalizados(cultivo)),
                            y: .value("Cultivo", cultivo.emoji + " " + cultivo.nombre)
                        )
                        .foregroundStyle(
                            LinearGradient(colors: [Color.agroGreenLight, Color.agroGreen],
                                           startPoint: .leading, endPoint: .trailing)
                        )
                        .cornerRadius(4)
                    }
                    .chartXAxisLabel("Días hasta cosecha", alignment: .center)
                    .chartXAxis {
                        AxisMarks(values: .automatic(desiredCount: 4)) { _ in
                            AxisGridLine(stroke: StrokeStyle(lineWidth: 0.5, dash: [3]))
                                .foregroundStyle(Color.gray.opacity(0.2))
                            AxisValueLabel()
                                .font(.system(size: 10))
                                .foregroundStyle(Color.gray)
                        }
                    }
                    .chartYAxis {
                        AxisMarks { _ in
                            AxisValueLabel()
                                .font(.system(size: 10))
                                .foregroundStyle(Color.agroTextDark.opacity(0.8))
                        }
                    }
                    .frame(height: 180)
                }

            }
            .padding(.horizontal, 16)
            .padding(.vertical, 20)
        }
    }

    // MARK: - Helpers

    private func diasNormalizados(_ c: Cultivo) -> Int {
        c.unidadTiempo == "meses" ? c.tiempo * 30 : c.tiempo * 7
    }

    @ViewBuilder
    private func statPill(value: String, label: String, icon: String, color: Color) -> some View {
        VStack(spacing: 4) {
            Image(systemName: icon)
                .font(.system(size: 16))
                .foregroundColor(color)
            Text(value)
                .font(.system(size: 20, weight: .black))
                .foregroundColor(.agroTextDark)
            Text(label)
                .font(.system(size: 10, weight: .semibold))
                .foregroundColor(.gray)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 12)
        .background(RoundedRectangle(cornerRadius: 12).fill(Color.white.opacity(0.75))
            .shadow(color: Color.agroGreenDark.opacity(0.06), radius: 4, x: 0, y: 2))
    }

    @ViewBuilder
    private func chartCard<Content: View>(title: String, @ViewBuilder content: () -> Content) -> some View {
        VStack(alignment: .leading, spacing: 10) {
            Text(title)
                .font(.system(size: 14, weight: .bold))
                .foregroundColor(.agroTextDark)
            content()
        }
        .padding(16)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(
            RoundedRectangle(cornerRadius: 16)
                .fill(Color.white.opacity(0.75))
                .shadow(color: Color.agroGreenDark.opacity(0.08), radius: 8, x: 0, y: 2)
        )
    }

    @ViewBuilder
    private func emptyChartPlaceholder(msg: String) -> some View {
        HStack(spacing: 14) {
            Circle()
                .stroke(Color.agroGreen.opacity(0.15), lineWidth: 2)
                .frame(width: 100, height: 100)
                .overlay(Image(systemName: "chart.pie.fill")
                    .font(.system(size: 34))
                    .foregroundColor(Color.agroGreen.opacity(0.2)))
            Text(msg)
                .font(.system(size: 12, weight: .semibold))
                .foregroundColor(.agroGreen.opacity(0.7))
        }
    }
}

#Preview {
    HomeView(selectedSection: .constant(.inicio))
        .environmentObject(AppState())
        .background(Color.agroGreenBg)
}
