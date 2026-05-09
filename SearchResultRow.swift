import SwiftUI

struct SearchResultRow: View {
    let result: SearchResult

    var body: some View {
        HStack(spacing: 14) {
            VStack(alignment: .leading, spacing: 6) {
                HStack(spacing: 8) {
                    Text(result.topic.title)
                        .font(.headline)
                        .foregroundStyle(.primary)

                    Text(result.matchType.rawValue)
                        .font(.caption2.weight(.medium))
                        .foregroundStyle(.tint)
                        .padding(.horizontal, 6)
                        .padding(.vertical, 2)
                        .background(Color.accentColor.opacity(0.1))
                        .clipShape(Capsule())
                }

                Text(result.matchSnippet)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                    .lineLimit(2)
            }

            Spacer()

            Image(systemName: "chevron.right")
                .font(.subheadline.weight(.semibold))
                .foregroundStyle(.tertiary)
        }
        .padding(14)
        .background(Color(.secondarySystemGroupedBackground))
        .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
    }
}

#Preview {
    SearchResultRow(result: SearchResult(
        category: SurvivalData.categories[0],
        topic: SurvivalData.categories[0].topics[0],
        matchSnippet: "A proven technique to prevent panic...",
        matchType: .title
    ))
    .padding()
    .background(Color(.systemGroupedBackground))
}
