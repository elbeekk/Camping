import SwiftUI

struct SearchView: View {
    @StateObject private var searchService = SearchService()
    @Environment(\.dismiss) private var dismiss

    var groupedResults: [String: [SearchResult]] {
        Dictionary(grouping: searchService.searchResults) { $0.category.title }
    }

    var body: some View {
        NavigationStack {
            if #available(iOS 17.0, *) {
                Group {
                    if searchService.searchText.isEmpty {
                        emptySearchView
                    } else if searchService.searchResults.isEmpty {
                        noResultsView
                    } else {
                        resultsList
                    }
                }
                .background(Color(.systemGroupedBackground))
                .searchable(
                    text: $searchService.searchText,
                    placement: .navigationBarDrawer(displayMode: .always),
                    prompt: "Search topics and content"
                )
                .onChange(of: searchService.searchText) { _, newValue in
                    searchService.search(newValue)
                }
                .navigationTitle("Search")
                .navigationBarTitleDisplayMode(.inline)
                .toolbar {
                    ToolbarItem(placement: .confirmationAction) {
                        Button("Done") {
                            dismiss()
                        }
                        .fontWeight(.semibold)
                    }
                }
            } else {
                // Fallback on earlier versions
            }
        }
    }

    private var emptySearchView: some View {
        VStack(spacing: 16) {
            Spacer()

            Image(systemName: "magnifyingglass")
                .font(.system(size: 50, weight: .light))
                .foregroundStyle(.tertiary)

            VStack(spacing: 6) {
                Text("Search Survival Topics")
                    .font(.title3.bold())

                Text("Find information across all categories")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            }

            Spacer()
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }

    private var noResultsView: some View {
        VStack(spacing: 16) {
            Spacer()

            Image(systemName: "doc.text.magnifyingglass")
                .font(.system(size: 50, weight: .light))
                .foregroundStyle(.tertiary)

            VStack(spacing: 6) {
                Text("No Results")
                    .font(.title3.bold())

                Text("Try different keywords")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            }

            Spacer()
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }

    private var resultsList: some View {
        ScrollView {
            LazyVStack(spacing: 16, pinnedViews: .sectionHeaders) {
                ForEach(Array(groupedResults.keys.sorted()), id: \.self) { categoryTitle in
                    SwiftUI.Section {
                        VStack(spacing: 10) {
                            ForEach(groupedResults[categoryTitle] ?? []) { result in
                                NavigationLink {
                                    TopicDetailView(topic: result.topic, categoryTitle: result.category.title)
                                } label: {
                                    SearchResultRow(result: result)
                                }
                                .buttonStyle(.plain)
                            }
                        }
                    } header: {
                        HStack {
                            Text(categoryTitle)
                                .font(.subheadline.weight(.semibold))
                                .foregroundStyle(.secondary)
                            Spacer()
                        }
                        .padding(.horizontal)
                        .padding(.vertical, 8)
                        .background(Color(.systemGroupedBackground))
                    }
                }
            }
            .padding(.horizontal)
            .padding(.bottom, 20)
        }
    }
}

#Preview {
    SearchView()
}
