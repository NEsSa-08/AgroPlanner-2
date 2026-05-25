import SwiftUI

// MARK: - CultivosView
struct CultivosView: View {
    @EnvironmentObject var appState: AppState
    @State private var search = ""
    @State private var filtroTipo: TipoCultivo? = nil
    @State private var selected: Cultivo? = nil

    var filtered: [Cultivo] {
        var r = appState.cultivos
        if !search.isEmpty {
            r = r.filter {
                $0.nombre.localizedCaseInsensitiveContains(search) ||
                $0.descripcion.localizedCaseInsensitiveContains(search)
            }
        }
        if let t = filtroTipo { r = r.filter { $0.tipo == t } }
        return r
    }

    var body: some View {
        VStack(spacing: 0) {
            AgroSearchBar(text: $search, placeholder: "Buscar cultivo...")

            // Filter chips
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 8) {
                    chip(label: "Todos", tipo: nil)
                    ForEach(TipoCultivo.allCases, id: \.self) { t in
                        chip(label: "\(t.emoji) \(t.nombre)", tipo: t)
                    }
                }
                .padding(.horizontal, 14).padding(.bottom, 10)
            }

            Divider().background(Color.agroGreen.opacity(0.2))

            if filtered.isEmpty {
                EmptyStateView(emoji: "🔍", title: "Sin resultados", subtitle: "Intenta con otro nombre o tipo.")
            } else {
                ScrollView {
                    LazyVStack(spacing: 0) {
                        ForEach(filtered) { c in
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

    @ViewBuilder
    private func chip(label: String, tipo: TipoCultivo?) -> some View {
        let sel = filtroTipo == tipo
        Button(action: { withAnimation { filtroTipo = tipo } }) {
            Text(label)
                .font(.system(size: 12, weight: .semibold))
                .foregroundColor(sel ? .white : .agroGreenDark)
                .padding(.horizontal, 12).padding(.vertical, 6)
                .background(Capsule().fill(sel ? Color.agroGreen : Color.white.opacity(0.7)))
        }.buttonStyle(.plain)
    }
}

// MARK: - CultivoRow
struct CultivoRow: View {
    @EnvironmentObject var appState: AppState
    let cultivo: Cultivo

    var body: some View {
        HStack(alignment: .center, spacing: 10) {
            // Emoji image
            Text(cultivo.emoji)
                .font(.system(size: 50))
                .frame(width: 68, height: 68)

            // Definicion + nombre
            VStack(alignment: .leading, spacing: 2) {
                Text("definicion")
                    .font(.system(size: 13, weight: .bold))
                    .foregroundColor(.agroTextDark)
                Text(cultivo.nombre)
                    .font(.system(size: 12, weight: .semibold))
                    .foregroundColor(.agroGreen)
                Text(cultivo.descripcion)
                    .font(.system(size: 11))
                    .foregroundColor(.gray)
                    .lineLimit(4)
            }
            .frame(maxWidth: .infinity, alignment: .leading)

            // Tiempo
            VStack(spacing: 3) {
                Text("Tiempo")
                    .font(.system(size: 11, weight: .bold))
                    .foregroundColor(.agroGreen)
                Text("\(cultivo.tiempo)")
                    .font(.system(size: 14, weight: .black))
                    .foregroundColor(.agroTextDark)
                Text(cultivo.unidadTiempo)
                    .font(.system(size: 10))
                    .foregroundColor(.gray)
            }
            .frame(width: 52)

            // Estacion
            VStack(spacing: 3) {
                Text("Estacion")
                    .font(.system(size: 11, weight: .bold))
                    .foregroundColor(.agroGreen)
                VStack(spacing: 1) {
                    ForEach(cultivo.estaciones, id: \.self) { e in
                        Text(e.emoji).font(.system(size: 16))
                    }
                }
            }
            .frame(width: 52)

            // Tipo + favorito
            VStack(spacing: 6) {
                Text("Tipo")
                    .font(.system(size: 11, weight: .bold))
                    .foregroundColor(.agroGreen)
                Text(cultivo.tipo.emoji).font(.system(size: 24))
                Button(action: { appState.toggleFavorito(cultivo) }) {
                    Image(systemName: cultivo.esFavorito ? "heart.fill" : "heart")
                        .foregroundColor(cultivo.esFavorito ? .red : .gray)
                        .font(.system(size: 13))
                }
            }
            .frame(width: 40)
        }
        .padding(.horizontal, 14).padding(.vertical, 10)
    }
}

// MARK: - CultivoDetailView
struct CultivoDetailView: View {
    @EnvironmentObject var appState: AppState
    @Environment(\.dismiss) var dismiss
    let cultivo: Cultivo

    var body: some View {
        NavigationView {
            ScrollView {
                VStack(alignment: .leading, spacing: 16) {

                    // Header
                    HStack(spacing: 16) {
                        Text(cultivo.emoji).font(.system(size: 80))
                        VStack(alignment: .leading, spacing: 6) {
                            Text(cultivo.nombre)
                                .font(.system(size: 22, weight: .black))
                                .foregroundColor(.agroTextDark)
                            HStack(spacing: 6) {
                                Text(cultivo.tipo.emoji)
                                Text(cultivo.tipo.nombre)
                                    .font(.system(size: 14, weight: .semibold))
                                    .foregroundColor(.agroGreen)
                            }
                        }
                        Spacer()
                        Button(action: { appState.toggleFavorito(cultivo) }) {
                            Image(systemName: cultivo.esFavorito ? "heart.fill" : "heart")
                                .font(.system(size: 28))
                                .foregroundColor(cultivo.esFavorito ? .red : .gray)
                        }
                    }

                    Divider()

                    InfoCard(title: "Descripción") {
                        Text(cultivo.descripcion).font(.system(size: 14)).foregroundColor(.secondary)
                    }

                    InfoCard(title: "⏱ Tiempo de Crecimiento") {
                        Text("\(cultivo.tiempo) \(cultivo.unidadTiempo)")
                            .font(.system(size: 22, weight: .black))
                            .foregroundColor(.agroGreenDark)
                    }

                    InfoCard(title: "🌡 Estaciones Favorables") {
                        HStack(spacing: 16) {
                            ForEach(cultivo.estaciones, id: \.self) { e in
                                VStack(spacing: 4) {
                                    Text(e.emoji).font(.system(size: 28))
                                    Text(e.nombre)
                                        .font(.system(size: 11, weight: .medium))
                                        .foregroundColor(.secondary)
                                }
                            }
                        }
                    }

                    if !cultivo.mesesSiembra.isEmpty {
                        InfoCard(title: "📅 Meses de Siembra", bg: Color.agroGreen.opacity(0.08)) {
                            FlowLayout(spacing: 6) {
                                ForEach(cultivo.mesesSiembra, id: \.self) { MonthBadge(mes: $0, color: .agroGreen) }
                            }
                        }
                    }
                    if !cultivo.mesesCosecha.isEmpty {
                        InfoCard(title: "🌾 Meses de Cosecha", bg: Color.orange.opacity(0.08)) {
                            FlowLayout(spacing: 6) {
                                ForEach(cultivo.mesesCosecha, id: \.self) { MonthBadge(mes: $0, color: .orange) }
                            }
                        }
                    }
                }
                .padding(20)
            }
            .background(Color.agroGreenBg.ignoresSafeArea())
            .navigationTitle(cultivo.nombre)
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Cerrar") { dismiss() }.font(.system(size: 15, weight: .semibold))
                }
            }
        }
    }
}
