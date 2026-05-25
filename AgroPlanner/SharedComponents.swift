import SwiftUI

// MARK: - Search Bar
struct AgroSearchBar: View {
    @Binding var text: String
    var placeholder: String = "Buscar..."

    var body: some View {
        HStack {
            Image(systemName: "magnifyingglass").foregroundColor(.gray)
            TextField(placeholder, text: $text).autocorrectionDisabled()
            if !text.isEmpty {
                Button(action: { text = "" }) {
                    Image(systemName: "xmark.circle.fill").foregroundColor(.gray)
                }
            }
        }
        .padding(.horizontal, 14).padding(.vertical, 11)
        .background(Color.white.opacity(0.85))
        .cornerRadius(12)
        .padding(.horizontal, 14).padding(.top, 12).padding(.bottom, 8)
    }
}

// MARK: - Star Rating (display)
struct StarRatingView: View {
    let rating: Int
    var max: Int = 5
    var color: Color = .orange
    var size: CGFloat = 14

    var body: some View {
        HStack(spacing: 2) {
            ForEach(1...max, id: \.self) { i in
                Image(systemName: i <= rating ? "star.fill" : "star")
                    .font(.system(size: size))
                    .foregroundColor(i <= rating ? color : .gray.opacity(0.35))
            }
        }
    }
}

// MARK: - Info Card Section
struct InfoCard<Content: View>: View {
    let title: String
    var bg: Color = Color.white.opacity(0.8)
    @ViewBuilder let content: () -> Content

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(title)
                .font(.system(size: 11, weight: .black))
                .tracking(1)
                .foregroundColor(.agroGreenDark)
                .textCase(.uppercase)
            content()
        }
        .padding(14)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(RoundedRectangle(cornerRadius: 12).fill(bg))
    }
}

// MARK: - Bottom scroll hint
struct ScrollHintArrow: View {
    var body: some View {
        Image(systemName: "arrowtriangle.down.fill")
            .foregroundColor(.agroGreenDark)
            .padding(.vertical, 10)
    }
}

// MARK: - Flow Layout (for tags/badges)
struct FlowLayout: Layout {
    var spacing: CGFloat = 8

    func sizeThatFits(proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) -> CGSize {
        layout(sizes: subviews.map { $0.sizeThatFits(.unspecified) }, width: proposal.width ?? .infinity).size
    }

    func placeSubviews(in bounds: CGRect, proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) {
        let result = layout(sizes: subviews.map { $0.sizeThatFits(.unspecified) }, width: bounds.width)
        for (offset, subview) in zip(result.offsets, subviews) {
            subview.place(at: CGPoint(x: bounds.minX + offset.x, y: bounds.minY + offset.y), proposal: .unspecified)
        }
    }

    private func layout(sizes: [CGSize], width: CGFloat) -> (offsets: [CGPoint], size: CGSize) {
        var offsets: [CGPoint] = []
        var x: CGFloat = 0; var y: CGFloat = 0; var rowH: CGFloat = 0; var totalH: CGFloat = 0
        for size in sizes {
            if x + size.width > width, x > 0 { x = 0; y += rowH + spacing; rowH = 0 }
            offsets.append(CGPoint(x: x, y: y))
            x += size.width + spacing
            rowH = max(rowH, size.height)
            totalH = y + rowH
        }
        return (offsets, CGSize(width: width, height: totalH))
    }
}

// MARK: - Month Badge
struct MonthBadge: View {
    let mes: Int
    let color: Color
    private let nombres = ["Ene","Feb","Mar","Abr","May","Jun","Jul","Ago","Sep","Oct","Nov","Dic"]
    var body: some View {
        Text(nombres[mes - 1])
            .font(.system(size: 12, weight: .semibold))
            .foregroundColor(.white)
            .padding(.horizontal, 10).padding(.vertical, 5)
            .background(Capsule().fill(color))
    }
}

// MARK: - Empty State
struct EmptyStateView: View {
    let emoji: String
    let title: String
    let subtitle: String

    var body: some View {
        VStack(spacing: 14) {
            Spacer()
            Text(emoji).font(.system(size: 70))
            Text(title).font(.system(size: 20, weight: .bold)).foregroundColor(.agroGreenDark)
            Text(subtitle).font(.system(size: 14)).foregroundColor(.gray).multilineTextAlignment(.center)
            Spacer()
        }
        .padding()
    }
}
