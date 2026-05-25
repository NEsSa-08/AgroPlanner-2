import SwiftUI

struct SidebarView: View {
    @Binding var selectedSection: AgroSection
    @Binding var isShowing: Bool
    @EnvironmentObject var appState: AppState

    // Alerta de salida
    @State private var showSalirAlert = false

    private let mainItems: [NavItem] = [
        NavItem(title: "INICIO",       section: .inicio),
        NavItem(title: "CULTIVOS",     section: .cultivos),
        NavItem(title: "FAVORITOS",    section: .favoritos),
        NavItem(title: "CALENDARIO",   section: .calendario),
        NavItem(title: "FERTILIZANTE", section: .fertilizante),
        NavItem(title: "PESTICIDAS",   section: .pesticidas),
    ]

    private let miCultivoItems: [NavItem] = [
        NavItem(title: "MI CULTIVO",     section: .miCultivo),
        NavItem(title: "NOTIFICACIONES", section: .notificaciones),
        NavItem(title: "OPCIONES",       section: .opciones),
    ]

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {

            // ── Cabecera de perfil ──────────────────────────────────────
            VStack(alignment: .leading, spacing: 0) {
                HStack(spacing: 12) {
                    // Avatar con inicial o icono
                    ZStack {
                        Circle()
                            .fill(appState.isLoggedIn
                                  ? LinearGradient(colors: [Color.agroGreen, Color.agroGreenDark],
                                                   startPoint: .topLeading, endPoint: .bottomTrailing)
                                  : LinearGradient(colors: [Color.gray.opacity(0.4), Color.gray.opacity(0.6)],
                                                   startPoint: .topLeading, endPoint: .bottomTrailing))
                            .frame(width: 52, height: 52)
                        if appState.isLoggedIn {
                            Text(String(appState.userName.prefix(1)).uppercased())
                                .font(.system(size: 22, weight: .black))
                                .foregroundColor(.white)
                        } else {
                            Image(systemName: "person.fill")
                                .resizable().scaledToFit()
                                .frame(width: 24, height: 24)
                                .foregroundColor(.white.opacity(0.8))
                        }
                    }

                    VStack(alignment: .leading, spacing: 2) {
                        if appState.isLoggedIn {
                            Text(appState.userName)
                                .font(.system(size: 15, weight: .black))
                                .foregroundColor(.agroTextDark)
                                .lineLimit(1)
                            Text(appState.userEmail)
                                .font(.system(size: 11))
                                .foregroundColor(.gray)
                                .lineLimit(1)
                        } else {
                            Text("INVITADO")
                                .font(.system(size: 16, weight: .black))
                                .foregroundColor(.agroTextDark)
                            Text("Sin sesión iniciada")
                                .font(.system(size: 11))
                                .foregroundColor(.gray)
                        }
                    }

                    Spacer()

                    // Hamburger close
                    Button(action: { withAnimation(.spring()) { isShowing = false } }) {
                        Image(systemName: "line.3.horizontal")
                            .font(.system(size: 20, weight: .semibold))
                            .foregroundColor(.agroTextDark)
                    }
                }
                .padding(.horizontal, 16)
                .padding(.top, 20)
                .padding(.bottom, 12)

                // Indicador de estado
                HStack(spacing: 6) {
                    Circle()
                        .fill(appState.isLoggedIn ? Color.agroGreen : Color.orange)
                        .frame(width: 8, height: 8)
                    Text(appState.isLoggedIn ? "Conectado" : "Modo sin conexión")
                        .font(.system(size: 11, weight: .medium))
                        .foregroundColor(appState.isLoggedIn ? .agroGreen : .orange)
                }
                .padding(.horizontal, 16)
                .padding(.bottom, 14)
            }
            .background(Color.agroGreenBg.opacity(0.6))

            Divider().background(Color.agroGreen.opacity(0.3))

            // ── Items de navegación ─────────────────────────────────────
            ScrollView(.vertical, showsIndicators: false) {
                VStack(alignment: .leading, spacing: 0) {

                    ForEach(mainItems) { item in
                        sidebarRow(item: item)
                    }

                    Text("MI CULTIVO")
                        .font(.system(size: 12, weight: .black))
                        .foregroundColor(.agroGreen)
                        .tracking(1)
                        .padding(.horizontal, 16)
                        .padding(.top, 22)
                        .padding(.bottom, 8)

                    ForEach(miCultivoItems) { item in
                        sidebarRow(item: item)
                    }

                    // SALIR separado con confirmación
                    Divider()
                        .background(Color.agroGreen.opacity(0.15))
                        .padding(.vertical, 8)

                    Button(action: { showSalirAlert = true }) {
                        HStack(spacing: 10) {
                            Rectangle()
                                .frame(width: 4).foregroundColor(.red.opacity(0.7)).cornerRadius(2)
                                .opacity(0)
                            Image(systemName: "rectangle.portrait.and.arrow.right")
                                .font(.system(size: 13))
                                .foregroundColor(.red.opacity(0.8))
                            Text("SALIR")
                                .font(.system(size: 13, weight: .bold))
                                .foregroundColor(.red.opacity(0.8))
                                .tracking(0.5)
                            Spacer()
                        }
                        .padding(.vertical, 11)
                        .padding(.horizontal, 16)
                    }
                    .buttonStyle(.plain)
                }
                .padding(.top, 8)
            }

            // DB info footer
            VStack(spacing: 4) {
                Divider().background(Color.agroGreen.opacity(0.2))
                HStack(spacing: 4) {
                    Image(systemName: "cylinder.fill")
                        .font(.system(size: 10)).foregroundColor(.agroGreen.opacity(0.6))
                    Text("SQLite · \(DatabaseManager.shared.totalCultivos) cultivos")
                        .font(.system(size: 10))
                        .foregroundColor(.gray.opacity(0.7))
                }
                .padding(.vertical, 8)
            }
        }
        .frame(width: 210)
        .background(
            Color.agroSidebarBg
                .overlay(LinearGradient(colors: [Color.agroGreenLight.opacity(0.08), .clear],
                                        startPoint: .top, endPoint: .bottom))
        )
        .overlay(Rectangle().frame(width: 1).foregroundColor(Color.agroGreen.opacity(0.20)), alignment: .trailing)
        // ── Alerta de salida hermosa ─────────────────────────────────
        .alert("¿De verdad quieres salir? 🥺", isPresented: $showSalirAlert) {
            Button("¡Me quedo! ", role: .cancel) { }
            Button("Salir ", role: .destructive) {
                if appState.isLoggedIn { appState.cerrarSesion() }
                // Breve pausa para guardar sesión antes de cerrar la app
                DispatchQueue.main.asyncAfter(deadline: .now() + 0.3) {
                    exit(0)
                }
            }
        } message: {
            Text("Esta app hermosa te va a extrañar... \nTus cultivos necesitan tu atención.")
        }
    }

    @ViewBuilder
    private func sidebarRow(item: NavItem) -> some View {
        let isSelected = selectedSection == item.section
        Button(action: {
            withAnimation(.spring(response: 0.3)) {
                selectedSection = item.section
                isShowing = false
            }
        }) {
            HStack(spacing: 10) {
                if isSelected {
                    Rectangle()
                        .frame(width: 4).foregroundColor(.agroGreen).cornerRadius(2)
                }
                Text(item.title)
                    .font(.system(size: 13, weight: isSelected ? .bold : .semibold))
                    .foregroundColor(isSelected ? .agroGreenDark : .agroTextDark.opacity(0.75))
                    .tracking(0.5)
                Spacer()
            }
            .padding(.vertical, 11)
            .padding(.leading, isSelected ? 12 : 16)
            .padding(.trailing, 16)
            .background(isSelected ? Color.agroGreen.opacity(0.12) : Color.clear)
        }
        .buttonStyle(.plain)
    }
}
