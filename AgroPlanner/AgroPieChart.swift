import SwiftUI
import Charts

// MARK: - Reusable Pie Chart
struct AgroPieChart: View {
    let title: String
    let data: [CropChartData]
    let emptyMessage: String?

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text(title)
                .font(.system(size: 15, weight: .bold))
                .foregroundColor(.agroTextDark)

            if data.isEmpty {
                // Empty state
                HStack(alignment: .center, spacing: 16) {
                    ZStack {
                        Circle()
                            .stroke(Color.agroGreen.opacity(0.15), lineWidth: 2)
                            .frame(width: 120, height: 120)
                        Image(systemName: "chart.pie.fill")
                            .font(.system(size: 40))
                            .foregroundColor(Color.agroGreen.opacity(0.25))
                    }
                    if let msg = emptyMessage {
                        Text(msg)
                            .font(.system(size: 12, weight: .semibold))
                            .foregroundColor(.agroGreen)
                            .multilineTextAlignment(.leading)
                    }
                }
            } else {
                HStack(alignment: .center, spacing: 20) {
                    // Pie
                    Chart(data) { item in
                        SectorMark(
                            angle: .value("Value", item.value),
                            innerRadius: .ratio(0.0),
                            angularInset: 2
                        )
                        .foregroundStyle(item.color)
                        .cornerRadius(4)
                    }
                    .frame(width: 130, height: 130)

                    // Legend
                    VStack(alignment: .leading, spacing: 6) {
                        ForEach(data) { item in
                            HStack(spacing: 6) {
                                RoundedRectangle(cornerRadius: 3)
                                    .fill(item.color)
                                    .frame(width: 12, height: 12)
                                Text(item.name)
                                    .font(.system(size: 12, weight: .medium))
                                    .foregroundColor(.agroTextDark.opacity(0.8))
                            }
                        }
                    }
                }
            }
        }
        .padding(16)
        .background(
            RoundedRectangle(cornerRadius: 16)
                .fill(Color.white.opacity(0.70))
                .shadow(color: Color.agroGreenDark.opacity(0.08), radius: 8, x: 0, y: 2)
        )
    }
}
