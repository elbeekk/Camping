import SwiftUI

struct DisclaimerView: View {
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 16) {
                    // Header
                    headerCard

                    // Disclaimers
                    disclaimerCard(
                        title: "General Information Only",
                        text: "This app provides general survival education for informational purposes only. It is not a substitute for professional training or emergency services."
                    )

                    disclaimerCard(
                        title: "No Guarantee of Safety",
                        text: "Following this guidance does not guarantee safety. Outcomes depend on environment, condition, resources, and weather."
                    )

                    disclaimerCard(
                        title: "Seek Professional Training",
                        text: "We recommend completing certified wilderness survival and first aid courses before venturing into wilderness areas."
                    )

                    disclaimerCard(
                        title: "Food and Plant Safety",
                        text: "Never eat plants or mushrooms unless you can identify them with 100% certainty. Misidentification can be fatal."
                    )

                    disclaimerCard(
                        title: "Fire Safety",
                        text: "Only build fires when necessary. Always follow local regulations and be aware of fire danger conditions."
                    )

                    disclaimerCard(
                        title: "Medical Emergencies",
                        text: "This app does not provide medical advice. For emergencies, contact professional services immediately."
                    )

                    // Final note
                    noteCard
                }
                .padding(.horizontal)
                .padding(.bottom, 20)
            }
            .background(Color(.systemGroupedBackground))
            .navigationTitle("Disclaimer")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .confirmationAction) {
                    Button("Done") {
                        dismiss()
                    }
                    .fontWeight(.semibold)
                }
            }
        }
    }

    private var headerCard: some View {
        HStack(spacing: 14) {
            Image(systemName: "info.circle.fill")
                .font(.title)
                .foregroundStyle(.white)
                .frame(width: 50, height: 50)
                .background(Color.blue.gradient)
                .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))

            VStack(alignment: .leading, spacing: 2) {
                Text("Safety Disclaimer")
                    .font(.headline)
                Text("Please read before using this app")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            }

            Spacer()
        }
        .padding(16)
        .frame(maxWidth: .infinity)
        .background(Color(.secondarySystemGroupedBackground))
        .clipShape(RoundedRectangle(cornerRadius: 14, style: .continuous))
    }

    private func disclaimerCard(title: String, text: String) -> some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(title)
                .font(.subheadline.weight(.semibold))
                .foregroundStyle(.primary)

            Text(text)
                .font(.subheadline)
                .foregroundStyle(.secondary)
        }
        .padding(14)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(Color(.secondarySystemGroupedBackground))
        .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
    }

    private var noteCard: some View {
        HStack(alignment: .top, spacing: 12) {
            Image(systemName: "exclamationmark.triangle.fill")
                .font(.body)
                .foregroundStyle(.orange)

            Text("By using this app, you acknowledge that wilderness survival involves inherent risks. Always tell someone where you're going.")
                .font(.subheadline)
                .foregroundStyle(.primary)
        }
        .padding(14)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(Color.orange.opacity(0.12))
        .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
    }
}

#Preview {
    DisclaimerView()
}
