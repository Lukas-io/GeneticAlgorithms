import SwiftUI

struct BonusConceptsView: View {
    @State private var selectedConcept: BonusConcept?

    var body: some View {
        ScrollView {
            VStack(spacing: 16) {
                VStack(alignment: .leading, spacing: 4) {
                    Text("More Info")
                        .font(.largeTitle)
                        .fontWeight(.bold)
                    Text("Not required but worth knowing")
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                }
                .frame(maxWidth: .infinity, alignment: .leading)

                ForEach(bonusConcepts) { concept in
                    Button {
                        selectedConcept = concept
                    } label: {
                        BonusCard(concept: concept)
                    }
                    .buttonStyle(.plain)
                }
            }
            .padding()
        }
        .background(Color(.systemGroupedBackground))
        .sheet(item: $selectedConcept) { concept in
            BonusDetailView(concept: concept)
        }
    }
}

struct BonusCard: View {
    let concept: BonusConcept

    private var cardColor: Color {
        switch concept.title {
        case "Elitism": return .orange
        case "Adaptive Mutation Rate": return .purple
        case "Crossover Variants": return .teal
        case "Premature Convergence": return .red
        case "Multi-Objective GA": return .indigo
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
                    Image(systemName: concept.icon)
                        .font(.system(size: 22, weight: .semibold))
                        .foregroundColor(cardColor)
                }
                VStack(alignment: .leading, spacing: 2) {
                    Text(concept.title)
                        .font(.headline)
                        .foregroundColor(.primary)
                    Text(concept.whyItMatters)
                        .font(.caption)
                        .foregroundColor(cardColor)
                }
                Spacer()
                Image(systemName: "chevron.up")
                    .font(.caption)
                    .foregroundStyle(.tertiary)
            }
            Text(concept.whatItIs)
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

struct BonusDetailView: View {
    let concept: BonusConcept

    private var cardColor: Color {
        switch concept.title {
        case "Elitism": return .orange
        case "Adaptive Mutation Rate": return .purple
        case "Crossover Variants": return .teal
        case "Premature Convergence": return .red
        case "Multi-Objective GA": return .indigo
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
                            Image(systemName: concept.icon)
                                .font(.system(size: 28, weight: .semibold))
                                .foregroundColor(cardColor)
                        }
                        VStack(alignment: .leading, spacing: 4) {
                            Text("Bonus Concept")
                                .font(.caption)
                                .fontWeight(.bold)
                                .foregroundColor(cardColor)
                                .padding(.horizontal, 8)
                                .padding(.vertical, 2)
                                .background(cardColor.opacity(0.12))
                                .clipShape(Capsule())
                            Text(concept.title)
                                .font(.title)
                                .fontWeight(.bold)
                        }
                    }

                    // Summary cards
                    InfoCard(title: "What it is", content: concept.whatItIs, color: .blue)
                    InfoCard(title: "Knapsack analogy", content: concept.knapsackAnalogy, color: .orange)
                    InfoCard(title: "Why it matters", content: concept.whyItMatters, color: .green)

                    // Deep dive
                    VStack(alignment: .leading, spacing: 12) {
                        Label("Deep Dive", systemImage: "book.fill")
                            .font(.title3)
                            .fontWeight(.semibold)

                        Text(concept.deepDive)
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
    BonusConceptsView()
}
