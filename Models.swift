import Foundation

struct Category: Identifiable {
    let id = UUID()
    let title: String
    let systemImage: String
    let description: String
    let topics: [Topic]
}

struct Topic: Identifiable {
    let id = UUID()
    let title: String
    let summary: String
    let tags: [String]
    let sections: [Section]

    var searchableText: String {
        let sectionText = sections.map { section in
            let bodyText = section.body.joined(separator: " ")
            let warningText = section.warning ?? ""
            return "\(section.heading) \(bodyText) \(warningText)"
        }.joined(separator: " ")

        return "\(title) \(summary) \(tags.joined(separator: " ")) \(sectionText)".lowercased()
    }
}

struct Section: Identifiable {
    let id = UUID()
    let heading: String
    let body: [String]
    let warning: String?

    init(heading: String, body: [String], warning: String? = nil) {
        self.heading = heading
        self.body = body
        self.warning = warning
    }
}

struct SearchResult: Identifiable {
    let id = UUID()
    let category: Category
    let topic: Topic
    let matchSnippet: String
    let matchType: MatchType

    enum MatchType: String {
        case title = "Title"
        case tag = "Tag"
        case content = "Content"
    }
}
