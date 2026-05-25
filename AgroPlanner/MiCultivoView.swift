import SwiftUI

// MARK: - MiCultivoView
struct MiCultivoView: View {
    @EnvironmentObject var appState: AppState
    @State private var jardinIdx: Int = 0
    @State private var showPlantPicker = false
    @State private var selectedParcelaIdx: Int? = nil
    @State private var showAddJardinAlert = false
    @State private var showRenameAlert = false
    @State private var newJardinName = ""
    @State private var showLogin = false

    private var currentJardin: Jardin? {
        guard jardinIdx < appState.jardines.count else { return nil }
        return appState.jardines[jardinIdx]
    }

    var body: some View {
        ZStack {
            mainContent

            // Feature gate superpuesto cuando no hay sesion
            if !appState.isLoggedIn {
                featureGate
            }
        }
        .sheet(isPresented: $showLogin) {
            LoginView().environmentObject(appState)
        }
    }

    // MARK: - Feature Gate
    private var featureGate: some View {
        ZStack {
            // Graficas de fondo difuminadas
            blurredCharts
                .blur(radius: 10)
                .allowsHitTesting(false)

            // Capa oscura semitransparente
            Color.black.opacity(0.45)
                .ignoresSafeArea()

            // Tarjeta central
            VStack(spacing: 0) {
                Spacer()

                VStack(spacing: 20) {
                    // Icono candado animado
                    ZStack {
                        Circle()
                            .fill(
                                LinearGradient(
                                    colors: [Color.agroGreen.opacity(0.25), Color.agroGreenDark.opacity(0.15)],
                                    startPoint: .topLeading, endPoint: .bottomTrailing
                                )
                            )
                            .frame(width: 88, height: 88)
                        Image(systemName: "lock.fill")
                            .resizable().scaledToFit()
                            .frame(width: 36, height: 36)
                            .foregroundColor(.agroGreen)
                    }

                    VStack(spacing: 8) {
                        Text("Desbloquea tus estadísticas")
                            .font(.system(size: 20, weight: .black))
                            .foregroundColor(.white)
                            .multilineTextAlignment(.center)

                        Text("Inicia sesión para ver el progreso de tu cultivo,\ngráficas de crecimiento e historial de riegos.")
                            .font(.system(size: 13))
                            .foregroundColor(.white.opacity(0.80))
                            .multilineTextAlignment(.center)
                            .lineSpacing(3)
                            .padding(.horizontal, 12)
                    }

                    // Botones
                    VStack(spacing: 10) {
                        Button(action: { showLogin = true }) {
                            Text("Iniciar sesión")
                                .font(.system(size: 16, weight: .bold))
                                .foregroundColor(.white)
                                .frame(maxWidth: .infinity)
                                .padding(.vertical, 15)
                                .background(
                                    LinearGradient(
                                        colors: [Color.agroGreen, Color.agroGreenDark],
                                        startPoint: .leading, endPoint: .trailing
                                    )
                                    .cornerRadius(14)
                                )
                                .shadow(color: Color.agroGreenDark.opacity(0.35), radius: 8, x: 0, y: 4)
                        }

                        Button(action: { showLogin = true }) {
                            Text("Crear cuenta gratis")
                                .font(.system(size: 15, weight: .semibold))
                                .foregroundColor(.white)
                                .frame(maxWidth: .infinity)
                                .padding(.vertical, 14)
                                .background(
                                    RoundedRectangle(cornerRadius: 14)
                                        .stroke(Color.white.opacity(0.55), lineWidth: 1.5)
                                )
                        }
                    }
                    .padding(.horizontal, 4)

                    // Beneficios rapidos
                    HStack(spacing: 18) {
                        beneficio(icon: "chart.bar.fill",     texto: "Gráficas")
                        beneficio(icon: "icloud.fill",        texto: "Nube")
                        beneficio(icon: "bell.badge.fill",    texto: "Alertas")
                        beneficio(icon: "arrow.clockwise",    texto: "Sincronía")
                    }
                    .padding(.top, 4)
                }
                .padding(.horizontal, 28)
                .padding(.vertical, 32)
                .background(
                    RoundedRectangle(cornerRadius: 28)
                        .fill(.ultraThinMaterial)
                        .shadow(color: .black.opacity(0.25), radius: 20, x: 0, y: 10)
                )
                .padding(.horizontal, 20)

                Spacer()
            }
        }
    }

    @ViewBuilder
    private func beneficio(icon: String, texto: String) -> some View {
        VStack(spacing: 5) {
            Image(systemName: icon)
                .font(.system(size: 18))
                .foregroundColor(.agroGreen)
            Text(texto)
                .font(.system(size: 10, weight: .semibold))
                .foregroundColor(.white.opacity(0.80))
        }
    }

    // Graficas simuladas para el fondo difuminado
    private var blurredCharts: some View {
        VStack(spacing: 14) {
            // Barra de stats
            HStack(spacing: 12) {
                ForEach(["12\nParcelas", "8\nSembradas", "4\nVacías", "2\nListas"], id: \.self) { txt in
                    VStack(spacing: 2) {
                        ForEach(txt.components(separatedBy: "\n"), id: \.self) { part in
                            Text(part)
                                .font(.system(size: part.first?.isNumber == true ? 22 : 10, weight: .black))
                                .foregroundColor(part.first?.isNumber == true ? .agroGreen : .gray)
                        }
                    }
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 10)
                    .background(Color.white.opacity(0.7).cornerRadius(12))
                }
            }
            .padding(.horizontal, 16)

            // Grafica de barras falsa
            VStack(alignment: .leading, spacing: 10) {
                Text("Crecimiento mensual")
                    .font(.system(size: 13, weight: .bold))
                    .foregroundColor(.agroTextDark)

                HStack(alignment: .bottom, spacing: 8) {
                    ForEach([0.4, 0.65, 0.5, 0.8, 0.7, 0.9, 0.6], id: \.self) { h in
                        RoundedRectangle(cornerRadius: 6)
                            .fill(
                                LinearGradient(
                                    colors: [Color.agroGreen, Color.agroGreenDark],
                                    startPoint: .top, endPoint: .bottom
                                )
                            )
                            .frame(maxWidth: .infinity)
                            .frame(height: 120 * h)
                    }
                }
                .frame(height: 120)
            }
            .padding(16)
            .background(Color.white.opacity(0.8).cornerRadius(16))
            .padding(.horizontal, 16)

            // Grafica de linea falsa (SVG simple)
            VStack(alignment: .leading, spacing: 10) {
                Text("Historial de riegos")
                    .font(.system(size: 13, weight: .bold))
                    .foregroundColor(.agroTextDark)

                Canvas { ctx, size in
                    let pts: [CGFloat] = [0.3, 0.5, 0.4, 0.7, 0.6, 0.8, 0.75]
                    let w = size.width / CGFloat(pts.count - 1)
                    var path = Path()
                    for (i, v) in pts.enumerated() {
                        let x = CGFloat(i) * w
                        let y = size.height * (1 - v)
                        i == 0 ? path.move(to: CGPoint(x: x, y: y)) : path.addLine(to: CGPoint(x: x, y: y))
                    }
                    ctx.stroke(path, with: .color(Color.agroGreen), lineWidth: 3)
                }
                .frame(height: 80)
            }
            .padding(16)
            .background(Color.white.opacity(0.8).cornerRadius(16))
            .padding(.horizontal, 16)

            Spacer()
        }
        .padding(.top, 16)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color.agroGreenBg)
    }

    // MARK: - Contenido principal (visible despues de login)
    private var mainContent: some View {
        VStack(spacing: 0) {
            // Navigation bar
            HStack(spacing: 12) {
                Button(action: { if jardinIdx > 0 { withAnimation { jardinIdx -= 1 } } }) {
                    Image(systemName: "chevron.left")
                        .font(.system(size: 18, weight: .bold))
                        .foregroundColor(jardinIdx > 0 ? .agroTextDark : .gray.opacity(0.4))
                }.frame(width: 36, height: 36)

                Spacer()

                VStack(spacing: 1) {
                    Text(currentJardin?.nombre ?? "Sin Jardín")
                        .font(.system(size: 17, weight: .bold))
                        .foregroundColor(.agroTextDark)
                    Text("\(jardinIdx + 1) de \(appState.jardines.count)")
                        .font(.system(size: 10))
                        .foregroundColor(.gray)
                }
                .onTapGesture { showRenameAlert = true }

                Spacer()

                Button(action: { if jardinIdx < appState.jardines.count - 1 { withAnimation { jardinIdx += 1 } } }) {
                    Image(systemName: "chevron.right")
                        .font(.system(size: 18, weight: .bold))
                        .foregroundColor(jardinIdx < appState.jardines.count - 1 ? .agroTextDark : .gray.opacity(0.4))
                }.frame(width: 36, height: 36)

                // Garden tools button → add new garden
                Button(action: { showAddJardinAlert = true }) {
                    ZStack {
                        RoundedRectangle(cornerRadius: 8)
                            .fill(Color.agroGreenBg)
                            .frame(width: 42, height: 42)
                        Image(systemName: "plus.circle.fill")
                            .font(.system(size: 22))
                            .foregroundColor(.agroGreen)
                    }
                }
            }
            .padding(.horizontal, 16).padding(.vertical, 10)
            .background(Color.white.opacity(0.6))

            Divider().background(Color.agroGreen.opacity(0.2))

            if appState.jardines.isEmpty {
                emptyState
            } else if let jardin = currentJardin {
                gardenContent(jardin: jardin)
            }
        }
        .sheet(isPresented: $showPlantPicker) {
            if let idx = selectedParcelaIdx {
                PlantPickerView(jardinIdx: jardinIdx, parcelaIdx: idx)
                    .environmentObject(appState)
            }
        }
        .alert("Nuevo Jardín", isPresented: $showAddJardinAlert) {
            TextField("Nombre del jardín", text: $newJardinName)
            Button("Crear") {
                let n = newJardinName.isEmpty ? nil : newJardinName
                appState.agregarJardin(nombre: n)
                newJardinName = ""
                withAnimation { jardinIdx = appState.jardines.count - 1 }
            }
            Button("Cancelar", role: .cancel) { newJardinName = "" }
        }
        .alert("Renombrar Jardín", isPresented: $showRenameAlert) {
            TextField("Nuevo nombre", text: $newJardinName)
            Button("Guardar") {
                if let id = currentJardin?.id, !newJardinName.isEmpty {
                    appState.renombrarJardin(id: id, nombre: newJardinName)
                }
                newJardinName = ""
            }
            Button("Cancelar", role: .cancel) { newJardinName = "" }
        }
    }

    // MARK: - Garden grid
    @ViewBuilder
    private func gardenContent(jardin: Jardin) -> some View {
        VStack(spacing: 0) {
            // Stats bar
            statsBar(jardin: jardin)
                .padding(.horizontal, 16).padding(.vertical, 8)
                .background(Color.white.opacity(0.5))

            Divider().background(Color.agroGreen.opacity(0.15))

            // Legend
            legendRow
                .padding(.horizontal, 16).padding(.vertical, 6)

            // Grid
            ScrollView {
                LazyVGrid(
                    columns: Array(repeating: GridItem(.flexible(), spacing: 10), count: jardin.columnas),
                    spacing: 10
                ) {
                    ForEach(0 ..< jardin.parcelas.count, id: \.self) { idx in
                        ParcelaCell(
                            parcela: jardin.parcelas[idx],
                            onTap: {
                                selectedParcelaIdx = idx
                                showPlantPicker = true
                            },
                            onCosechar: { appState.cosechar(jardinIdx: jardinIdx, parcelaIdx: idx) }
                        )
                    }
                }
                .padding(14)
            }
        }
    }

    @ViewBuilder
    private func statsBar(jardin: Jardin) -> some View {
        let total    = jardin.parcelas.count
        let ocupadas = jardin.parcelas.filter { $0.cultivoEmoji != nil }.count
        let listas   = jardin.parcelas.filter { $0.estado == "lista" }.count

        HStack(spacing: 20) {
            statItem(value: "\(total)",    label: "Parcelas", color: .gray)
            statItem(value: "\(ocupadas)", label: "Sembradas", color: .agroGreen)
            statItem(value: "\(total - ocupadas)", label: "Vacías", color: .orange)
            statItem(value: "\(listas)",   label: "Listas 🌾", color: .green)
        }
    }

    @ViewBuilder
    private func statItem(value: String, label: String, color: Color) -> some View {
        VStack(spacing: 2) {
            Text(value).font(.system(size: 18, weight: .black)).foregroundColor(color)
            Text(label).font(.system(size: 10)).foregroundColor(.gray)
        }.frame(maxWidth: .infinity)
    }

    private var legendRow: some View {
        HStack(spacing: 14) {
            ForEach([("Vacía","#D4C5A9"), ("Sembrada","#8B6843"), ("Creciendo","#5BA82E"), ("Lista","#F6D84A")], id: \.0) { item in
                HStack(spacing: 4) {
                    Circle().fill(Color(hex: item.1)).frame(width: 9, height: 9)
                    Text(item.0).font(.system(size: 10)).foregroundColor(.gray)
                }
            }
            Spacer()
            Text("Tap = plantar  ·  Mantén = cosechar")
                .font(.system(size: 9))
                .foregroundColor(.gray.opacity(0.7))
        }
    }

    private var emptyState: some View {
        VStack(spacing: 16) {
            Spacer()
            Text("🌱").font(.system(size: 70))
            Text("No tienes jardines").font(.system(size: 20, weight: .bold)).foregroundColor(.agroGreenDark)
            Button(action: { showAddJardinAlert = true }) {
                Label("Crear Jardín", systemImage: "plus")
                    .font(.system(size: 15, weight: .semibold))
                    .foregroundColor(.white)
                    .padding(.horizontal, 26).padding(.vertical, 12)
                    .background(Capsule().fill(Color.agroGreen))
            }
            Spacer()
        }
    }
}

// MARK: - ParcelaCell
struct ParcelaCell: View {
    let parcela: Parcela
    let onTap: () -> Void
    let onCosechar: () -> Void

    private var bgColor: Color {
        switch parcela.estado {
        case "vacia":     return Color(hex: "#D4C5A9").opacity(0.55)
        case "sembrada":  return Color(hex: "#8B6843").opacity(0.40)
        case "creciendo": return Color.agroGreen.opacity(0.22)
        case "lista":     return Color.yellow.opacity(0.45)
        default:          return Color.gray.opacity(0.15)
        }
    }

    var body: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 10)
                .fill(bgColor)
                .overlay(RoundedRectangle(cornerRadius: 10)
                    .stroke(Color.agroGreenDark.opacity(0.20), lineWidth: 1))

            if let estado = parcela.cultivoEmoji != nil ? parcela.estado : nil, estado == "lista" {
                // Pulsing glow for ready cells
                RoundedRectangle(cornerRadius: 10)
                    .stroke(Color.yellow, lineWidth: 2)
                    .opacity(0.8)
            }

            VStack(spacing: 4) {
                if let emoji = parcela.cultivoEmoji {
                    Text(emoji).font(.system(size: 28))

                    if parcela.estado == "lista" {
                        Text("¡Lista!")
                            .font(.system(size: 9, weight: .black))
                            .foregroundColor(.green)
                    } else {
                        // Progress bar
                        GeometryReader { geo in
                            ZStack(alignment: .leading) {
                                Capsule().fill(Color.gray.opacity(0.25)).frame(height: 4)
                                Capsule().fill(Color.agroGreen)
                                    .frame(width: geo.size.width * parcela.progreso, height: 4)
                            }
                        }
                        .frame(height: 4).padding(.horizontal, 8)

                        Text("\(Int(parcela.progreso * 100))%")
                            .font(.system(size: 8, weight: .semibold))
                            .foregroundColor(.gray)
                    }
                } else {
                    Image(systemName: "plus")
                        .font(.system(size: 20, weight: .ultraLight))
                        .foregroundColor(Color.agroGreenDark.opacity(0.35))
                }
            }
            .padding(6)
        }
        .aspectRatio(1, contentMode: .fit)
        .onTapGesture(perform: onTap)
        .onLongPressGesture(perform: onCosechar)
        .contextMenu {
            if parcela.cultivoEmoji != nil {
                Button(role: .destructive, action: onCosechar) {
                    Label("Cosechar / Vaciar", systemImage: "scissors")
                }
            }
        }
    }
}

// MARK: - PlantPickerView
struct PlantPickerView: View {
    @EnvironmentObject var appState: AppState
    @Environment(\.dismiss) var dismiss
    @State private var search = ""

    let jardinIdx: Int
    let parcelaIdx: Int

    private var parcela: Parcela? {
        guard jardinIdx < appState.jardines.count,
              parcelaIdx < appState.jardines[jardinIdx].parcelas.count
        else { return nil }
        return appState.jardines[jardinIdx].parcelas[parcelaIdx]
    }

    var filteredCultivos: [Cultivo] {
        guard !search.isEmpty else { return appState.cultivos }
        return appState.cultivos.filter { $0.nombre.localizedCaseInsensitiveContains(search) }
    }

    var body: some View {
        NavigationView {
            Group {
                if let p = parcela, p.cultivoEmoji != nil {
                    plantedInfo(p)
                } else {
                    cropPicker
                }
            }
            .navigationTitle(parcela?.cultivoEmoji != nil ? "Mi Parcela" : "Elegir Cultivo")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Cerrar") { dismiss() }
                }
            }
        }
    }

    @ViewBuilder
    private var cropPicker: some View {
        VStack(spacing: 0) {
            AgroSearchBar(text: $search, placeholder: "Buscar cultivo...")
            List(filteredCultivos) { c in
                Button(action: {
                    appState.plantar(jardinIdx: jardinIdx, parcelaIdx: parcelaIdx, cultivo: c)
                    dismiss()
                }) {
                    HStack(spacing: 12) {
                        Text(c.emoji).font(.system(size: 32))
                        VStack(alignment: .leading, spacing: 3) {
                            Text(c.nombre).font(.system(size: 14, weight: .semibold)).foregroundColor(.agroTextDark)
                            Text("\(c.tiempo) \(c.unidadTiempo) · \(c.tipo.nombre)")
                                .font(.system(size: 12)).foregroundColor(.gray)
                        }
                        Spacer()
                        Image(systemName: "chevron.right").foregroundColor(.gray.opacity(0.5))
                    }
                }
                .buttonStyle(.plain)
            }
            .listStyle(.plain)
        }
    }

    @ViewBuilder
    private func plantedInfo(_ p: Parcela) -> some View {
        ScrollView {
            VStack(spacing: 22) {
                Text(p.cultivoEmoji ?? "🌱").font(.system(size: 90))

                Text(p.cultivoNombre ?? "Cultivo")
                    .font(.system(size: 24, weight: .black))
                    .foregroundColor(.agroTextDark)

                // Estado badge
                let (statusText, statusColor): (String, Color) = {
                    switch p.estado {
                    case "sembrada":  return ("Recién sembrada 🌱", .agroGreen)
                    case "creciendo": return ("Creciendo... 🌿", .green)
                    case "lista":     return ("¡Lista para cosechar! 🌾", .orange)
                    default:          return ("", .gray)
                    }
                }()
                Text(statusText)
                    .font(.system(size: 16, weight: .semibold))
                    .foregroundColor(statusColor)
                    .padding(.horizontal, 16).padding(.vertical, 8)
                    .background(Capsule().fill(statusColor.opacity(0.12)))

                // Progress
                VStack(spacing: 10) {
                    Text("Progreso de crecimiento")
                        .font(.system(size: 13, weight: .semibold))
                        .foregroundColor(.gray)
                    GeometryReader { geo in
                        ZStack(alignment: .leading) {
                            RoundedRectangle(cornerRadius: 8).fill(Color.gray.opacity(0.18)).frame(height: 14)
                            RoundedRectangle(cornerRadius: 8).fill(Color.agroGreen)
                                .frame(width: geo.size.width * p.progreso, height: 14)
                                .animation(.spring(), value: p.progreso)
                        }
                    }
                    .frame(height: 14).padding(.horizontal, 2)
                    Text("\(Int(p.progreso * 100))%")
                        .font(.system(size: 20, weight: .black))
                        .foregroundColor(.agroGreenDark)
                }
                .padding(.horizontal, 40)

                if let fecha = p.fechaSiembra {
                    HStack(spacing: 6) {
                        Image(systemName: "calendar").foregroundColor(.gray)
                        Text("Sembrado: \(fecha.formatted(.dateTime.day().month(.abbreviated).year()))")
                            .font(.system(size: 13)).foregroundColor(.gray)
                    }
                }

                // Action button
                Button(action: {
                    appState.cosechar(jardinIdx: jardinIdx, parcelaIdx: parcelaIdx)
                    dismiss()
                }) {
                    Label("Cosechar y Vaciar Parcela", systemImage: "scissors")
                        .font(.system(size: 15, weight: .semibold))
                        .foregroundColor(.white)
                        .padding(.horizontal, 28).padding(.vertical, 14)
                        .background(Capsule().fill(Color.orange))
                }
            }
            .padding(.horizontal, 24).padding(.vertical, 32)
        }
    }
}

// MARK: - Color from Hex helper
extension Color {
    init(hex: String) {
        let h = hex.trimmingCharacters(in: CharacterSet.alphanumerics.inverted)
        var int: UInt64 = 0
        Scanner(string: h).scanHexInt64(&int)
        let r, g, b: Double
        switch h.count {
        case 6:
            r = Double((int >> 16) & 0xFF) / 255
            g = Double((int >>  8) & 0xFF) / 255
            b = Double( int        & 0xFF) / 255
        default:
            r = 1; g = 1; b = 1
        }
        self.init(red: r, green: g, blue: b)
    }
}
