import SwiftUI

// MARK: - PesticidasyView
struct PesticidasyView: View {
    @EnvironmentObject var appState: AppState
    @State private var search = ""
    @State private var selected: Pesticida? = nil

    var filtered: [Pesticida] {
        guard !search.isEmpty else { return appState.pesticidas }
        return appState.pesticidas.filter {
            $0.nombre.localizedCaseInsensitiveContains(search) ||
            $0.descripcion.localizedCaseInsensitiveContains(search) ||
            $0.plagasObjetivo.contains(where: { $0.localizedCaseInsensitiveContains(search) })
        }
    }

    var body: some View {
        VStack(spacing: 0) {
            AgroSearchBar(text: $search, placeholder: "Buscar pesticida o plaga...")
            Divider().background(Color.agroGreen.opacity(0.2))

            if filtered.isEmpty {
                EmptyStateView(emoji: "🔍", title: "Sin resultados", subtitle: "Intenta con otro término.")
            } else {
                ScrollView {
                    LazyVStack(spacing: 0) {
                        ForEach(filtered) { p in
                            PesticidaRow(pesticida: p, onTap: { selected = p })
                            Divider().background(Color.agroGreen.opacity(0.12))
                        }
                        ScrollHintArrow()
                    }
                }
            }
        }
        .sheet(item: $selected) { p in
            PesticidaDetailView(pesticida: p)
        }
    }
}

// MARK: - PesticidaRow
struct PesticidaRow: View {
    let pesticida: Pesticida
    let onTap: () -> Void

    var body: some View {
        HStack(alignment: .center, spacing: 12) {
            ZStack {
                RoundedRectangle(cornerRadius: 10)
                    .fill(Color(red: 0.90, green: 0.96, blue: 0.90))
                    .frame(width: 80, height: 80)
                Text(pesticida.emoji).font(.system(size: 44))
            }

            VStack(alignment: .leading, spacing: 5) {
                Text(pesticida.nombre)
                    .font(.system(size: 14, weight: .bold))
                    .foregroundColor(.agroTextDark)
                Button(action: onTap) {
                    Text("Como hacerlo")
                        .font(.system(size: 13, weight: .semibold))
                        .foregroundColor(.agroGreen)
                        .underline()
                }.buttonStyle(.plain)
                if !pesticida.plagasObjetivo.isEmpty {
                    Text(pesticida.plagasObjetivo.prefix(2).joined(separator: " · "))
                        .font(.system(size: 10)).foregroundColor(.gray).lineLimit(1)
                }
            }
            .frame(maxWidth: .infinity, alignment: .leading)

            VStack(spacing: 4) {
                Text("Dificultad")
                    .font(.system(size: 11, weight: .bold)).foregroundColor(.agroGreen)
                StarRatingView(rating: pesticida.dificultad)
            }.frame(width: 72)

            VStack(spacing: 4) {
                Text("Efectividad")
                    .font(.system(size: 11, weight: .bold)).foregroundColor(.agroGreen)
                StarRatingView(rating: pesticida.efectividad, color: .green)
            }.frame(width: 72)
        }
        .padding(.horizontal, 14).padding(.vertical, 12)
        .contentShape(Rectangle())
        .onTapGesture(perform: onTap)
    }
}

// MARK: - PesticidaDetailView
struct PesticidaDetailView: View {
    @Environment(\.dismiss) var dismiss
    let pesticida: Pesticida

    var body: some View {
        NavigationView {
            ScrollView {
                VStack(alignment: .leading, spacing: 16) {
                    // Header
                    HStack(spacing: 16) {
                        ZStack {
                            RoundedRectangle(cornerRadius: 16)
                                .fill(Color(red: 0.90, green: 0.96, blue: 0.90))
                                .frame(width: 80, height: 80)
                            Text(pesticida.emoji).font(.system(size: 48))
                        }
                        VStack(alignment: .leading, spacing: 8) {
                            Text(pesticida.nombre)
                                .font(.system(size: 20, weight: .black)).foregroundColor(.agroTextDark)
                            HStack(spacing: 14) {
                                VStack(spacing: 2) {
                                    Text("Dificultad").font(.system(size: 10)).foregroundColor(.gray)
                                    StarRatingView(rating: pesticida.dificultad)
                                }
                                Divider().frame(height: 28)
                                VStack(spacing: 2) {
                                    Text("Efectividad").font(.system(size: 10)).foregroundColor(.gray)
                                    StarRatingView(rating: pesticida.efectividad, color: .green)
                                }
                            }
                        }
                    }

                    Divider()

                    InfoCard(title: "¿Qué es?") {
                        Text(pesticida.descripcion).font(.system(size: 14)).foregroundColor(.secondary)
                    }

                    InfoCard(title: "🔧 Cómo Prepararlo", bg: Color.agroGreenLight.opacity(0.15)) {
                        Text(pesticida.comoHacerlo).font(.system(size: 14)).foregroundColor(.secondary)
                    }

                    if !pesticida.plagasObjetivo.isEmpty {
                        InfoCard(title: "🎯 Plagas Objetivo", bg: Color.orange.opacity(0.08)) {
                            VStack(alignment: .leading, spacing: 6) {
                                ForEach(pesticida.plagasObjetivo, id: \.self) { plaga in
                                    Label(plaga, systemImage: "ant.fill")
                                        .font(.system(size: 13))
                                        .foregroundColor(.secondary)
                                }
                            }
                        }
                    }

                    InfoCard(title: "⚠️ Precauciones") {
                        Text("Úsalo con guantes. No aplicar con viento. Mantener fuera del alcance de niños y mascotas.")
                            .font(.system(size: 14)).foregroundColor(.secondary)
                    }
                }
                .padding(20)
            }
            .background(Color.agroGreenBg.ignoresSafeArea())
            .navigationTitle(pesticida.nombre)
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Cerrar") { dismiss() }
                }
            }
        }
    }
}
