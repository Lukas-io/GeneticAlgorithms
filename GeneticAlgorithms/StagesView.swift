import SwiftUI

struct StagesView: View {
    @State private var selectedStage: GAConcept?

    var body: some View {
        ScrollView {
            VStack(spacing: 16) {
                Text("GA Stages")
                    .font(.largeTitle)
                    .fontWeight(.bold)
                    .frame(maxWidth: .infinity, alignment: .leading)

                ForEach(gaStages) { stage in
                    Button {
                        selectedStage = stage
                    } label: {
                        StageCard(stage: stage)
                    }
                    .buttonStyle(.plain)
                }
            }
            .padding()
        }
        .background(Color(.systemGroupedBackground))
        .sheet(item: $selectedStage) { stage in
            StageDetailView(stage: stage)
        }
    }
}

struct StageCard: View {
    let stage: GAConcept

    var body: some View {
        HStack(spacing: 16) {
            ZStack {
                Circle()
                    .fill(stageColor.opacity(0.15))
                    .frame(width: 56, height: 56)
                VStack(spacing: 2) {
                    Image(systemName: stage.icon)
                        .font(.system(size: 20, weight: .semibold))
                        .foregroundColor(stageColor)
                    if let step = stage.stepNumber {
                        Text("Step \(step)")
                            .font(.system(size: 8, weight: .bold))
                            .foregroundColor(stageColor)
                    }
                }
            }

            VStack(alignment: .leading, spacing: 6) {
                Text(stage.title)
                    .font(.headline)
                    .foregroundColor(.primary)
                Text(stage.whatItDoes)
                    .font(.subheadline)
                    .foregroundColor(.secondary)
                    .lineLimit(2)
            }

            Spacer()

            Image(systemName: "chevron.up")
                .font(.caption)
                .foregroundStyle(.tertiary)
        }
        .padding()
        .background(Color(.systemBackground))
        .clipShape(RoundedRectangle(cornerRadius: 14))
        .shadow(color: .black.opacity(0.05), radius: 4, y: 2)
    }

    private var stageColor: Color {
        let colors: [Color] = [.blue, .orange, .green, .purple, .red, .teal, .indigo]
        if let step = stage.stepNumber {
            return colors[(step - 1) % colors.count]
        }
        return .blue
    }
}

struct StageDetailView: View {
    let stage: GAConcept

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 24) {
                    Spacer().frame(height: 8)

                    // Header
                    HStack(spacing: 16) {
                        ZStack {
                            Circle()
                                .fill(stageColor.opacity(0.15))
                                .frame(width: 64, height: 64)
                            Image(systemName: stage.icon)
                                .font(.system(size: 28, weight: .semibold))
                                .foregroundColor(stageColor)
                        }
                        VStack(alignment: .leading, spacing: 4) {
                            if let step = stage.stepNumber {
                                Text("Step \(step)")
                                    .font(.caption)
                                    .fontWeight(.bold)
                                    .foregroundColor(stageColor)
                                    .padding(.horizontal, 8)
                                    .padding(.vertical, 2)
                                    .background(stageColor.opacity(0.12))
                                    .clipShape(Capsule())
                            }
                            Text(stage.title)
                                .font(.title)
                                .fontWeight(.bold)
                        }
                    }

                    // Quick summary cards
                    InfoCard(title: "What it does", content: stage.whatItDoes, color: .blue)
                    InfoCard(title: "Knapsack analogy", content: stage.knapsackAnalogy, color: .orange)
                    InfoCard(title: "Why it matters", content: stage.whyItMatters, color: .green)

                    // Deep dive
                    VStack(alignment: .leading, spacing: 12) {
                        Label("Deep Dive", systemImage: "book.fill")
                            .font(.title3)
                            .fontWeight(.semibold)

                        Text(stage.deepDive)
                            .font(.body)
                            .foregroundColor(.secondary)
                            .lineSpacing(4)
                    }
                    .padding()
                    .background(Color(.systemBackground))
                    .clipShape(RoundedRectangle(cornerRadius: 14))
                }
                .padding()
            }
            .background(Color(.systemGroupedBackground))
            .toolbar(.hidden)
        }
        .presentationDetents([.medium, .fraction(0.95)])
        .presentationDragIndicator(.visible)
    }

    private var stageColor: Color {
        let colors: [Color] = [.blue, .orange, .green, .purple, .red, .teal, .indigo]
        if let step = stage.stepNumber {
            return colors[(step - 1) % colors.count]
        }
        return .blue
    }
}

struct InfoCard: View {
    let title: String
    let content: String
    let color: Color

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(title.uppercased())
                .font(.caption)
                .fontWeight(.bold)
                .foregroundColor(color)
            Text(content)
                .font(.body)
                .foregroundColor(.primary)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding()
        .background(color.opacity(0.08))
        .clipShape(RoundedRectangle(cornerRadius: 12))
    }
}

#Preview {
    StagesView()
}
