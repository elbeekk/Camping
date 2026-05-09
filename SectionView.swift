import SwiftUI

struct SectionView: View {
    let section: Section

    var body: some View {
        VStack(alignment: .leading, spacing: 14) {
            // Section Header
            Text(section.heading)
                .font(.title3.bold())
                .foregroundStyle(.primary)

            // Body Content
            VStack(alignment: .leading, spacing: 10) {
                ForEach(Array(section.body.enumerated()), id: \.offset) { index, text in
                    HStack(alignment: .top, spacing: 12) {
                        Circle()
                            .fill(Color.accentColor)
                            .frame(width: 6, height: 6)
                            .padding(.top, 7)

                        Text(text)
                            .font(.body)
                            .foregroundStyle(.primary)
                            .fixedSize(horizontal: false, vertical: true)
                    }
                }
            }

            // Warning if present
            if let warning = section.warning {
                WarningCallout(text: warning)
                    .padding(.top, 4)
            }
        }
        .padding(16)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(Color(.secondarySystemGroupedBackground))
        .clipShape(RoundedRectangle(cornerRadius: 14, style: .continuous))
    }
}

#Preview {
    VStack {
        SectionView(section: SurvivalData.categories[0].topics[0].sections[0])
        SectionView(section: SurvivalData.categories[0].topics[1].sections[0])
    }
    .padding()
    .background(Color(.systemGroupedBackground))
}
