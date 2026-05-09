import SwiftUI

struct EmergencyHelpView: View {
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 16) {
                    // Header Warning
                    headerCard

                    // Life-threatening conditions
                    emergencySection(
                        title: "Life-Threatening",
                        icon: "heart.slash.fill",
                        color: .red,
                        items: [
                            "Severe bleeding that won't stop",
                            "Difficulty breathing or chest pain",
                            "Loss of consciousness",
                            "Signs of heart attack or stroke",
                            "Severe allergic reaction",
                            "Poisoning or toxic ingestion"
                        ]
                    )

                    // Serious injuries
                    emergencySection(
                        title: "Serious Injuries",
                        icon: "cross.case.fill",
                        color: .orange,
                        items: [
                            "Suspected broken spine or neck",
                            "Deep wounds exposing bone",
                            "Signs of internal bleeding",
                            "Severe burns covering large areas",
                            "Head injuries with vomiting",
                            "Venomous animal encounters"
                        ]
                    )

                    // Environmental emergencies
                    emergencySection(
                        title: "Environmental",
                        icon: "thermometer.sun.fill",
                        color: .purple,
                        items: [
                            "Severe hypothermia",
                            "Heat stroke",
                            "Near-drowning",
                            "Lightning strike",
                            "Severe frostbite"
                        ]
                    )

                    // How to signal
                    signalSection

                    // Important note
                    noteCard
                }
                .padding(.horizontal)
                .padding(.bottom, 20)
            }
            .background(Color(.systemGroupedBackground))
            .navigationTitle("Emergency Help")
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
            Image(systemName: "exclamationmark.triangle.fill")
                .font(.title)
                .foregroundStyle(.white)
                .frame(width: 50, height: 50)
                .background(Color.red.gradient)
                .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))

            VStack(alignment: .leading, spacing: 2) {
                Text("Seek Emergency Help")
                    .font(.headline)
                Text("When any of these conditions occur")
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

    private func emergencySection(title: String, icon: String, color: Color, items: [String]) -> some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack(spacing: 10) {
                Image(systemName: icon)
                    .font(.body.weight(.semibold))
                    .foregroundStyle(color)

                Text(title)
                    .font(.headline)
            }

            VStack(alignment: .leading, spacing: 8) {
                ForEach(items, id: \.self) { item in
                    HStack(alignment: .top, spacing: 10) {
                        Circle()
                            .fill(color.opacity(0.6))
                            .frame(width: 5, height: 5)
                            .padding(.top, 7)

                        Text(item)
                            .font(.subheadline)
                            .foregroundStyle(.primary)
                    }
                }
            }
        }
        .padding(16)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(Color(.secondarySystemGroupedBackground))
        .clipShape(RoundedRectangle(cornerRadius: 14, style: .continuous))
    }

    private var signalSection: some View {
        VStack(alignment: .leading, spacing: 14) {
            HStack(spacing: 10) {
                Image(systemName: "antenna.radiowaves.left.and.right")
                    .font(.body.weight(.semibold))
                    .foregroundStyle(Color.accentColor)

                Text("How to Signal")
                    .font(.headline)
            }

            VStack(alignment: .leading, spacing: 12) {
                signalItem(icon: "phone.fill", text: "Call 911 (US), 112 (EU), or 000 (AU)")
                signalItem(icon: "3.circle.fill", text: "Three of anything is a distress signal")
                signalItem(icon: "light.beacon.max.fill", text: "Use mirrors or fire to signal aircraft")
                signalItem(icon: "xmark.circle.fill", text: "X on ground = need medical help")
            }
        }
        .padding(16)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(Color(.secondarySystemGroupedBackground))
        .clipShape(RoundedRectangle(cornerRadius: 14, style: .continuous))
    }

    private func signalItem(icon: String, text: String) -> some View {
        HStack(spacing: 12) {
            Image(systemName: icon)
                .font(.subheadline)
                .foregroundStyle(Color.accentColor)
                .frame(width: 20)

            Text(text)
                .font(.subheadline)
        }
    }

    private var noteCard: some View {
        HStack(alignment: .top, spacing: 12) {
            Image(systemName: "info.circle.fill")
                .font(.body)
                .foregroundStyle(.blue)

            Text("This app is for educational purposes. In a real emergency, contact professional services immediately.")
                .font(.subheadline)
                .foregroundStyle(.primary)
        }
        .padding(14)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(Color.blue.opacity(0.1))
        .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
    }
}

#Preview {
    EmergencyHelpView()
}
