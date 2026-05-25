import SwiftUI

// MARK: - FavoritosView
struct FavoritosView: View {
    @EnvironmentObject var appState: AppState
    @State private var selected: Cultivo? = nil

    var body: some View {
        Group {
            if appState.favoritos.isEmpty {
                EmptyStateView(
                    emoji: "💚",
                    title: "Sin favoritos",
                    subtitle: "Toca el ♥ en cualquier cultivo para guardarlo aquí."
                )
            } else {
                ScrollView {
                    LazyVStack(spacing: 0) {
                        ForEach(appState.favoritos) { c in
                            CultivoRow(cultivo: c)
                                .contentShape(Rectangle())
                                .onTapGesture { selected = c }
                            Divider().background(Color.agroGreen.opacity(0.12))
                        }
                        ScrollHintArrow()
                    }
                }
            }
        }
        .sheet(item: $selected) { c in
            CultivoDetailView(cultivo: c).environmentObject(appState)
        }
    }
}

// MARK: - DiarioView
struct DiarioView: View {
    @EnvironmentObject var appState: AppState
    @State private var showAdd = false

    var body: some View {
        VStack(spacing: 0) {
            // Top bar
            HStack {
                Text("\(appState.diario.count) entradas")
                    .font(.system(size: 13)).foregroundColor(.gray)
                Spacer()
                Button(action: { showAdd = true }) {
                    Label("Nueva entrada", systemImage: "plus")
                        .font(.system(size: 13, weight: .semibold))
                        .foregroundColor(.white)
                        .padding(.horizontal, 16).padding(.vertical, 8)
                        .background(Capsule().fill(Color.agroGreen))
                }
            }
            .padding(.horizontal, 16).padding(.vertical, 10)

            Divider().background(Color.agroGreen.opacity(0.2))

            if appState.diario.isEmpty {
                EmptyStateView(
                    emoji: "📔",
                    title: "Diario vacío",
                    subtitle: "Registra tus actividades,\nobservaciones y notas del jardín."
                )
            } else {
                List {
                    ForEach(appState.diario) { entrada in
                        DiarioRow(entrada: entrada)
                    }
                    .onDelete { appState.eliminarEntrada(at: $0) }
                }
                .listStyle(.plain)
            }
        }
        .sheet(isPresented: $showAdd) {
            AddDiarioEntryView().environmentObject(appState)
        }
    }
}

struct DiarioRow: View {
    let entrada: EntradaDiario
    var body: some View {
        HStack(spacing: 12) {
            ZStack {
                Circle().fill(Color.agroGreenBg).frame(width: 46, height: 46)
                Text(entrada.emoji).font(.system(size: 24))
            }
            VStack(alignment: .leading, spacing: 3) {
                Text(entrada.titulo)
                    .font(.system(size: 14, weight: .bold)).foregroundColor(.agroTextDark)
                if !entrada.contenido.isEmpty {
                    Text(entrada.contenido)
                        .font(.system(size: 12)).foregroundColor(.gray).lineLimit(2)
                }
                HStack(spacing: 6) {
                    Text(entrada.fecha.formatted(.dateTime.day().month().year()))
                        .font(.system(size: 11)).foregroundColor(.gray)
                    if let cultivo = entrada.cultivoNombre {
                        Text("· \(cultivo)").font(.system(size: 11)).foregroundColor(.agroGreen)
                    }
                }
            }
        }
        .padding(.vertical, 4)
    }
}

struct AddDiarioEntryView: View {
    @EnvironmentObject var appState: AppState
    @Environment(\.dismiss) var dismiss
    @State private var titulo = ""
    @State private var contenido = ""
    @State private var emoji = "🌱"
    @State private var cultivoNombre: String? = nil

    private let emojis = ["🌱","🌿","🍀","🌸","🌻","🍅","🥕","🌽","🍄","💧","☀️","🌧️","🐛","🦋","✂️","🪣","🌾","🧺"]

    var body: some View {
        NavigationView {
            Form {
                Section(header: Text("Emoji")) {
                    ScrollView(.horizontal, showsIndicators: false) {
                        HStack(spacing: 4) {
                            ForEach(emojis, id: \.self) { e in
                                Button(action: { emoji = e }) {
                                    Text(e).font(.system(size: 28))
                                        .padding(8)
                                        .background(
                                            RoundedRectangle(cornerRadius: 8)
                                                .fill(emoji == e ? Color.agroGreenBg : Color.clear)
                                        )
                                }
                            }
                        }
                    }
                    .listRowInsets(EdgeInsets(top: 8, leading: 0, bottom: 8, trailing: 0))
                }

                Section(header: Text("Título")) {
                    TextField("¿Qué hiciste hoy?", text: $titulo)
                }

                Section(header: Text("Notas")) {
                    TextEditor(text: $contenido)
                        .frame(minHeight: 90)
                }

                Section(header: Text("Cultivo relacionado (opcional)")) {
                    Picker("Cultivo", selection: $cultivoNombre) {
                        Text("Ninguno").tag(String?.none)
                        ForEach(appState.cultivos) { c in
                            Text("\(c.emoji) \(c.nombre)").tag(Optional(c.nombre))
                        }
                    }
                }
            }
            .navigationTitle("Nueva Entrada")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button("Cancelar") { dismiss() }
                }
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Guardar") {
                        guard !titulo.isEmpty else { return }
                        appState.agregarEntrada(EntradaDiario(
                            titulo: titulo, contenido: contenido,
                            emoji: emoji, cultivoNombre: cultivoNombre))
                        dismiss()
                    }
                    .disabled(titulo.isEmpty)
                    .font(.system(size: 15, weight: .bold))
                }
            }
        }
    }
}

// MARK: - NotificacionesView
struct NotificacionesView: View {
    @EnvironmentObject var appState: AppState

    var body: some View {
        Group {
            if appState.notificaciones.isEmpty {
                EmptyStateView(emoji: "🔔", title: "Sin notificaciones", subtitle: "Todo al día en tu jardín.")
            } else {
                List(appState.notificaciones) { n in
                    HStack(spacing: 14) {
                        ZStack {
                            Circle().fill(n.tipo.color.opacity(0.14)).frame(width: 46, height: 46)
                            Text(n.emoji).font(.system(size: 24))
                        }
                        VStack(alignment: .leading, spacing: 3) {
                            Text(n.titulo).font(.system(size: 13, weight: .bold)).foregroundColor(.agroTextDark)
                            Text(n.mensaje).font(.system(size: 12)).foregroundColor(.gray)
                        }
                    }
                    .padding(.vertical, 4)
                }
                .listStyle(.plain)
            }
        }
    }
}

// MARK: - OpcionesView
struct OpcionesView: View {
    @EnvironmentObject var appState: AppState
    @State private var notisEnabled = true
    @State private var showResetAlert = false
    @State private var showLogin = false
    @State private var showLogoutAlert = false

    var body: some View {
        List {

            // Seccion de cuenta
            Section(header: Text("Mi Cuenta")) {
                if appState.isLoggedIn {
                    HStack(spacing: 14) {
                        ZStack {
                            Circle()
                                .fill(Color.agroGreenBg)
                                .frame(width: 46, height: 46)
                            Image(systemName: "person.fill")
                                .font(.system(size: 22))
                                .foregroundColor(.agroGreen)
                        }
                        VStack(alignment: .leading, spacing: 3) {
                            Text(appState.userName)
                                .font(.system(size: 15, weight: .bold))
                                .foregroundColor(.agroTextDark)
                            Text(appState.userEmail)
                                .font(.system(size: 12))
                                .foregroundColor(.gray)
                        }
                    }
                    .padding(.vertical, 4)

                    Button(role: .destructive, action: { showLogoutAlert = true }) {
                        Label("Cerrar sesión", systemImage: "arrow.backward.circle")
                            .font(.system(size: 14))
                    }
                } else {
                    Button(action: { showLogin = true }) {
                        HStack(spacing: 12) {
                            Image(systemName: "person.crop.circle.badge.plus")
                                .font(.system(size: 20))
                                .foregroundColor(.agroGreen)
                            VStack(alignment: .leading, spacing: 2) {
                                Text("Iniciar sesión")
                                    .font(.system(size: 15, weight: .semibold))
                                    .foregroundColor(.agroTextDark)
                                Text("Accede a estadísticas y sincronización en la nube")
                                    .font(.system(size: 12))
                                    .foregroundColor(.gray)
                            }
                            Spacer()
                            Image(systemName: "chevron.right")
                                .font(.system(size: 12))
                                .foregroundColor(.gray.opacity(0.5))
                        }
                        .padding(.vertical, 4)
                    }
                }
            }
            Section(header: Text("General")) {
                Toggle("Notificaciones", isOn: $notisEnabled)
                Label("Idioma: Español", systemImage: "globe")
                    .font(.system(size: 14))
            }

            Section(header: Text("Mis Datos")) {
                LabeledContent("Cultivos", value: "\(appState.cultivos.count)")
                LabeledContent("Fertilizantes", value: "\(appState.fertilizantes.count)")
                LabeledContent("Pesticidas", value: "\(appState.pesticidas.count)")
                LabeledContent("Jardines", value: "\(appState.jardines.count)")
                LabeledContent("Entradas de diario", value: "\(appState.diario.count)")
            }

            Section(header: Text("Acerca de")) {
                LabeledContent("Versión", value: "1.0.0")
                LabeledContent("Región", value: "Chiapas, México")
                LabeledContent("Desarrollado con", value: "Brayan y Vanessa")
                Link("Reportar un problema", destination: URL(string: "mailto:soporte@agroplanner.mx")!)
                    .font(.system(size: 14))
            }

            Section {
                Button(role: .destructive, action: { showResetAlert = true }) {
                    Label("Restablecer Jardines y Diario", systemImage: "arrow.counterclockwise")
                        .font(.system(size: 14))
                }
            }
        }
        .listStyle(.insetGrouped)
        .sheet(isPresented: $showLogin) {
            LoginView().environmentObject(appState)
        }
        .alert("¿Cerrar sesión?", isPresented: $showLogoutAlert) {
            Button("Cerrar sesión", role: .destructive) { appState.cerrarSesion() }
            Button("Cancelar", role: .cancel) {}
        } message: {
            Text("Se cerrará tu sesión en este dispositivo.")
        }
        .alert("¿Restablecer datos?", isPresented: $showResetAlert) {
            Button("Restablecer", role: .destructive) { appState.resetJardinesYDiario() }
            Button("Cancelar", role: .cancel) {}
        } message: {
            Text("Se eliminarán todos los jardines y entradas del diario. Los cultivos, fertilizantes y pesticidas se conservarán.")
        }
    }
}
