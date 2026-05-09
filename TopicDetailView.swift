import SwiftUI

struct TopicDetailView: View {
    let topic: Topic
    let categoryTitle: String

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                // Summary Header
                summaryCard

                // Content Sections
                ForEach(topic.sections) { section in
                    SectionView(section: section)
                }
            }
            .padding(.horizontal)
            .padding(.bottom, 30)
        }
        .background(Color(.systemGroupedBackground))
        .navigationTitle(topic.title)
        .navigationBarTitleDisplayMode(.large)
    }

    private var summaryCard: some View {
        VStack(alignment: .leading, spacing: 14) {
            Text(topic.summary)
                .font(.body)
                .foregroundStyle(.primary)

            if !topic.tags.isEmpty {
                Divider()

                FlowLayout(spacing: 8) {
                    ForEach(topic.tags, id: \.self) { tag in
                        Text(tag)
                            .font(.caption.weight(.medium))
                            .foregroundStyle(.tint)
                            .padding(.horizontal, 10)
                            .padding(.vertical, 6)
                            .background(Color.accentColor.opacity(0.1))
                            .clipShape(Capsule())
                    }
                }
            }
        }
        .padding(16)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(Color(.secondarySystemGroupedBackground))
        .clipShape(RoundedRectangle(cornerRadius: 14, style: .continuous))
    }
}

#Preview {
    NavigationStack {
        TopicDetailView(
            topic: SurvivalData.categories[0].topics[0],
            categoryTitle: "First 10 Minutes"
        )
    }
}
