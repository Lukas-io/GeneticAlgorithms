import SwiftUI

struct SelectionTypesView: View {
    @State private var selectedType: SelectionType?

    var body: some View {
        ScrollView {
            VStack(spacing: 16) {
                Text("Selection Types")
                    .font(.largeTitle)
                    .fontWeight(.bold)
                    .frame(maxWidth: .infinity, alignment: .leading)

                ForEach(selectionTypes) { type in
                    Button {
                        selectedType = type
                    } label: {
                        SelectionCard(type: type)
                    }
                    .buttonStyle(.plain)
                }
            }
            .padding()
        }
        .background(Color(.systemGroupedBackground))
        .sheet(item: $selectedType) { type in
            SelectionDetailView(type: type)
        }
    }
}

struct SelectionCard: View {
    let type: SelectionType

    private var cardColor: Color {
        switch type.title {
        case "Roulette Wheel": return .pink
        case "Tournament": return .yellow
        case "Rank-Based": return .cyan
        case "Elitist Selection": return .orange
        default: return .blue
        }
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack(spacing: 12) {
                ZStack {
                    RoundedRectangle(cornerRadius: 12)
                        .fill(cardColor.opacity(0.15))
                        .frame(width: 48, height: 48)
                    Image(systemName: type.icon)
                        .font(.system(size: 22, weight: .semibold))
                        .foregroundColor(cardColor)
                }
                Text(type.title)
                    .font(.headline)
                    .foregroundColor(.primary)
                Spacer()
                Image(systemName: "chevron.up")
                    .font(.caption)
                    .foregroundStyle(.tertiary)
            }
            Text(type.summary)
                .font(.subheadline)
                .foregroundColor(.secondary)
                .lineSpacing(2)
        }
        .padding()
        .background(Color(.systemBackground))
        .clipShape(RoundedRectangle(cornerRadius: 14))
        .shadow(color: .black.opacity(0.05), radius: 4, y: 2)
    }
}

struct SelectionDetailView: View {
    let type: SelectionType

    private var cardColor: Color {
        switch type.title {
        case "Roulette Wheel": return .pink
        case "Tournament": return .yellow
        case "Rank-Based": return .cyan
        case "Elitist Selection": return .orange
        default: return .blue
        }
    }

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 24) {
                    Spacer().frame(height: 8)

                    // Header
                    HStack(spacing: 16) {
                        ZStack {
                            RoundedRectangle(cornerRadius: 16)
                                .fill(cardColor.opacity(0.15))
                                .frame(width: 64, height: 64)
                            Image(systemName: type.icon)
                                .font(.system(size: 28, weight: .semibold))
                                .foregroundColor(cardColor)
                        }
                        VStack(alignment: .leading, spacing: 4) {
                            Text("Selection Method")
                                .font(.caption)
                                .fontWeight(.bold)
                                .foregroundColor(cardColor)
                                .padding(.horizontal, 8)
                                .padding(.vertical, 2)
                                .background(cardColor.opacity(0.12))
                                .clipShape(Capsule())
                            Text(type.title)
                                .font(.title)
                                .fontWeight(.bold)
                        }
                    }

                    // Summary
                    InfoCard(title: "How it works", content: type.summary, color: cardColor)

                    // Deep dive
                    VStack(alignment: .leading, spacing: 12) {
                        Label("Deep Dive", systemImage: "book.fill")
                            .font(.title3)
                            .fontWeight(.semibold)

                        Text(type.deepDive)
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
}

#Preview {
    SelectionTypesView()
}
