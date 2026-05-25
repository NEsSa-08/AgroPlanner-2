import SwiftUI

struct ContentView: View {
    @StateObject private var appState = AppState()
    @State private var isSidebarOpen: Bool = false   // FIX: inicia cerrado
    @State private var selectedSection: AgroSection = .inicio

    var body: some View {
        GeometryReader { _ in
            VStack(spacing: 0) {
                AppHeaderView(isSidebarOpen: $isSidebarOpen, selectedSection: $selectedSection)
                    .zIndex(10)

                ZStack(alignment: .leading) {
                    LinearGradient(
                        colors: [Color.agroGreenBg, Color(red: 0.94, green: 0.99, blue: 0.91)],
                        startPoint: .top, endPoint: .bottom
                    )
                    .ignoresSafeArea(edges: .bottom)

                    activePage
                        .frame(maxWidth: .infinity, maxHeight: .infinity)
                        .offset(x: isSidebarOpen ? 210 : 0)
                        .animation(.spring(response: 0.35, dampingFraction: 0.82), value: isSidebarOpen)

                    if isSidebarOpen {
                        Color.black.opacity(0.18)
                            .ignoresSafeArea(edges: .bottom)
                            .offset(x: 210)
                            .onTapGesture {
                                withAnimation(.spring(response: 0.35)) { isSidebarOpen = false }
                            }
                        SidebarView(selectedSection: $selectedSection, isShowing: $isSidebarOpen)
                            .transition(.move(edge: .leading))
                            .zIndex(20)
                    }
                }
                .animation(.spring(response: 0.35, dampingFraction: 0.82), value: isSidebarOpen)
            }
        }
        .ignoresSafeArea(edges: .bottom)
        .environmentObject(appState)
    }

    @ViewBuilder
    private var activePage: some View {
        switch selectedSection {
        case .inicio:         HomeView(selectedSection: $selectedSection)
        case .cultivos:       CultivosView()
        case .favoritos:      FavoritosView()
        case .calendario:     CalendarioView()
        case .fertilizante:   FertilizantesView()
        case .pesticidas:     PesticidasyView()
        case .diario:         DiarioView()
        case .miCultivo:      MiCultivoView()
        case .notificaciones: NotificacionesView()
        case .opciones:       OpcionesView()
        case .salir:          HomeView(selectedSection: $selectedSection)  // redirect handled in sidebar
        }
    }
}

#Preview {
    ContentView()
}
