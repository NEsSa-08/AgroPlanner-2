import SwiftUI

// MARK: - FertilizantesView
struct FertilizantesView: View {
    @EnvironmentObject var appState: AppState
    @State private var search = ""
    @State private var selected: Fertilizante? = nil

    var filtered: [Fertilizante] {
        guard !search.isEmpty else { return appState.fertilizantes }
        return appState.fertilizantes.filter {
            $0.nombre.localizedCaseInsensitiveContains(search) ||
            $0.descripcion.localizedCaseInsensitiveContains(search)
        }
    }

    var body: some View {
        VStack(spacing: 0) {
            AgroSearchBar(text: $search, placeholder: "Buscar fertilizante...")
            Divider().background(Color.agroGreen.opacity(0.2))

            if filtered.isEmpty {
                EmptyStateView(emoji: "🔍", title: "Sin resultados", subtitle: "Intenta con otro término.")
            } else {
                ScrollView {
                    LazyVStack(spacing: 0) {
                        ForEach(filtered) { f in
                            FertilizanteRow(fertilizante: f, onTap: { selected = f })
                            Divider().background(Color.agroGreen.opacity(0.12))
                        }
                        ScrollHintArrow()
                    }
                }
            }
        }
        .sheet(item: $selected) { f in
            FertilizanteDetailView(fertilizante: f)
        }
    }
}

// MARK: - FertilizanteRow
struct FertilizanteRow: View {
    let fertilizante: Fertilizante
    let onTap: () -> Void

    var body: some View {
        HStack(alignment: .center, spacing: 12) {
            // Image area
            ZStack {
                RoundedRectangle(cornerRadius: 10)
                    .fill(Color(red: 0.95, green: 0.90, blue: 0.78))
                    .frame(width: 80, height: 80)
                Text(fertilizante.emoji).font(.system(size: 44))
            }

            // Name + link
            VStack(alignment: .leading, spacing: 6) {
                Text(fertilizante.nombre)
                    .font(.system(size: 14, weight: .bold))
                    .foregroundColor(.agroTextDark)
                Button(action: onTap) {
                    Text("Como hacerlo")
                        .font(.system(size: 13, weight: .semibold))
                        .foregroundColor(.agroGreen)
                        .underline()
                }.buttonStyle(.plain)
            }
            .frame(maxWidth: .infinity, alignment: .leading)

            // Dificultad
            VStack(spacing: 4) {
                Text("Dificultad")
                    .font(.system(size: 11, weight: .bold))
                    .foregroundColor(.agroGreen)
                StarRatingView(rating: fertilizante.dificultad)
            }.frame(width: 72)

            // Calidad
            VStack(spacing: 4) {
                Text("Calidad")
                    .font(.system(size: 11, weight: .bold))
                    .foregroundColor(.agroGreen)
                StarRatingView(rating: fertilizante.calidad)
            }.frame(width: 58)
        }
        .padding(.horizontal, 14).padding(.vertical, 12)
        .contentShape(Rectangle())
        .onTapGesture(perform: onTap)
    }
}

// MARK: - FertilizanteDetailView
struct FertilizanteDetailView: View {
    @Environment(\.dismiss) var dismiss
    let fertilizante: Fertilizante

    var body: some View {
        NavigationView {
            ScrollView {
                VStack(alignment: .leading, spacing: 16) {
                    // Header
                    HStack(spacing: 16) {
                        ZStack {
                            RoundedRectangle(cornerRadius: 16)
                                .fill(Color(red: 0.95, green: 0.90, blue: 0.78))
                                .frame(width: 80, height: 80)
                            Text(fertilizante.emoji).font(.system(size: 48))
                        }
                        VStack(alignment: .leading, spacing: 8) {
                            Text(fertilizante.nombre)
                                .font(.system(size: 20, weight: .black))
                                .foregroundColor(.agroTextDark)
                            HStack(spacing: 14) {
                                VStack(spacing: 2) {
                                    Text("Dificultad").font(.system(size: 10)).foregroundColor(.gray)
                                    StarRatingView(rating: fertilizante.dificultad)
                                }
                                Divider().frame(height: 28)
                                VStack(spacing: 2) {
                                    Text("Calidad").font(.system(size: 10)).foregroundColor(.gray)
                                    StarRatingView(rating: fertilizante.calidad)
                                }
                            }
                        }
                    }

                    Divider()

                    InfoCard(title: "¿Qué es?") {
                        Text(fertilizante.descripcion).font(.system(size: 14)).foregroundColor(.secondary)
                    }

                    InfoCard(title: "🔧 Cómo Hacerlo", bg: Color.agroGreenLight.opacity(0.15)) {
                        Text(fertilizante.comoHacerlo).font(.system(size: 14)).foregroundColor(.secondary)
                    }

                    // Difficulty visual
                    InfoCard(title: "📊 Valoración") {
                        HStack(spacing: 30) {
                            VStack(spacing: 6) {
                                Text("Dificultad").font(.system(size: 12)).foregroundColor(.gray)
                                StarRatingView(rating: fertilizante.dificultad, size: 20)
                                Text("\(fertilizante.dificultad)/5").font(.system(size: 12, weight: .bold)).foregroundColor(.agroTextDark)
                            }
                            VStack(spacing: 6) {
                                Text("Calidad").font(.system(size: 12)).foregroundColor(.gray)
                                StarRatingView(rating: fertilizante.calidad, color: .green, size: 20)
                                Text("\(fertilizante.calidad)/5").font(.system(size: 12, weight: .bold)).foregroundColor(.agroTextDark)
                            }
                        }
                    }
                }
                .padding(20)
            }
            .background(Color.agroGreenBg.ignoresSafeArea())
            .navigationTitle(fertilizante.nombre)
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Cerrar") { dismiss() }
                }
            }
        }
    }
}
