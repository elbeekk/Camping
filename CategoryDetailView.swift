import SwiftUI

struct CategoryDetailView: View {
    let category: Category
    @State private var searchText = ""

    var filteredTopics: [Topic] {
        if searchText.isEmpty {
            return category.topics
        }
        let query = searchText.lowercased()
        return category.topics.filter { topic in
            topic.title.lowercased().contains(query) ||
            topic.tags.contains(where: { $0.lowercased().contains(query) }) ||
            topic.summary.lowercased().contains(query)
        }
    }

    var body: some View {
        ScrollView {
            VStack(spacing: 16) {
                // Header Card
                headerCard

                // Topics List
                if filteredTopics.isEmpty {
                    emptyState
                } else {
                    topicsList
                }
            }
            .padding(.horizontal)
            .padding(.bottom, 20)
        }
        .background(Color(.systemGroupedBackground))
        .searchable(text: $searchText, prompt: "Search topics")
        .navigationTitle(category.title)
        .navigationBarTitleDisplayMode(.large)
    }

    private var headerCard: some View {
        HStack(spacing: 16) {
            Image(systemName: category.systemImage)
                .font(.system(size: 32))
                .foregroundStyle(.white)
                .frame(width: 64, height: 64)
                .background(Color.accentColor.gradient)
                .clipShape(RoundedRectangle(cornerRadius: 14, style: .continuous))

            VStack(alignment: .leading, spacing: 4) {
                Text("\(category.topics.count) Topics")
                    .font(.subheadline.weight(.medium))
                    .foregroundStyle(.secondary)

                Text(category.description)
                    .font(.subheadline)
                    .foregroundStyle(.primary)
                    .lineLimit(3)
            }
        }
        .padding(16)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(Color(.secondarySystemGroupedBackground))
        .clipShape(RoundedRectangle(cornerRadius: 14, style: .continuous))
    }

    private var topicsList: some View {
        VStack(spacing: 10) {
            ForEach(filteredTopics) { topic in
                NavigationLink(destination: TopicDetailView(topic: topic, categoryTitle: category.title)) {
                    TopicRow(topic: topic)
                }
                .buttonStyle(.plain)
            }
        }
    }

    private var emptyState: some View {
        VStack(spacing: 12) {
            Image(systemName: "magnifyingglass")
                .font(.system(size: 40))
                .foregroundStyle(.tertiary)

            Text("No topics found")
                .font(.headline)
                .foregroundStyle(.secondary)

            Text("Try a different search term")
                .font(.subheadline)
                .foregroundStyle(.tertiary)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 60)
    }
}

#Preview {
    NavigationStack {
        CategoryDetailView(category: SurvivalData.categories[0])
    }
}
