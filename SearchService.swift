import Foundation
import SwiftUI

@MainActor
class SearchService: ObservableObject {
    @Published var searchText: String = ""
    @Published var searchResults: [SearchResult] = []

    private let categories: [Category]

    init(categories: [Category] = SurvivalData.categories) {
        self.categories = categories
    }

    func search(_ query: String) {
        guard !query.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty else {
            searchResults = []
            return
        }

        let lowercasedQuery = query.lowercased()
        var results: [SearchResult] = []

        for category in categories {
            for topic in category.topics {
                // Check title match
                if topic.title.lowercased().contains(lowercasedQuery) {
                    results.append(SearchResult(
                        category: category,
                        topic: topic,
                        matchSnippet: topic.summary,
                        matchType: .title
                    ))
                    continue
                }

                // Check tag match
                if topic.tags.contains(where: { $0.lowercased().contains(lowercasedQuery) }) {
                    let matchingTag = topic.tags.first { $0.lowercased().contains(lowercasedQuery) } ?? ""
                    results.append(SearchResult(
                        category: category,
                        topic: topic,
                        matchSnippet: "Tag: \(matchingTag)",
                        matchType: .tag
                    ))
                    continue
                }

                // Check content match
                var foundInContent = false
                for section in topic.sections {
                    if foundInContent { break }

                    if section.heading.lowercased().contains(lowercasedQuery) {
                        results.append(SearchResult(
                            category: category,
                            topic: topic,
                            matchSnippet: section.heading,
                            matchType: .content
                        ))
                        foundInContent = true
                        break
                    }

                    for bodyText in section.body {
                        if bodyText.lowercased().contains(lowercasedQuery) {
                            let snippet = createSnippet(from: bodyText, query: lowercasedQuery)
                            results.append(SearchResult(
                                category: category,
                                topic: topic,
                                matchSnippet: snippet,
                                matchType: .content
                            ))
                            foundInContent = true
                            break
                        }
                    }

                    if !foundInContent, let warning = section.warning, warning.lowercased().contains(lowercasedQuery) {
                        let snippet = createSnippet(from: warning, query: lowercasedQuery)
                        results.append(SearchResult(
                            category: category,
                            topic: topic,
                            matchSnippet: "Warning: " + snippet,
                            matchType: .content
                        ))
                        foundInContent = true
                    }
                }
            }
        }

        // Remove duplicates (same topic)
        var seenTopics = Set<UUID>()
        searchResults = results.filter { result in
            if seenTopics.contains(result.topic.id) {
                return false
            }
            seenTopics.insert(result.topic.id)
            return true
        }
    }

    private func createSnippet(from text: String, query: String) -> String {
        let maxLength = 80
        let lowercasedText = text.lowercased()

        guard let range = lowercasedText.range(of: query) else {
            return String(text.prefix(maxLength)) + (text.count > maxLength ? "..." : "")
        }

        let queryStart = lowercasedText.distance(from: lowercasedText.startIndex, to: range.lowerBound)
        let startPos = max(0, queryStart - 20)

        let startIndex = text.index(text.startIndex, offsetBy: startPos)
        let endIndex = text.index(startIndex, offsetBy: min(maxLength, text.count - startPos), limitedBy: text.endIndex) ?? text.endIndex

        var snippet = String(text[startIndex..<endIndex])
        if startPos > 0 { snippet = "..." + snippet }
        if endIndex < text.endIndex { snippet = snippet + "..." }

        return snippet
    }
}
