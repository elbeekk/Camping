import SwiftUI

struct OnboardingView: View {
    @Environment(\.dismiss) private var dismiss
    let isFirstLaunch: Bool

    var body: some View {
        VStack(spacing: 0) {
            // Header
            VStack(spacing: 16) {
                Image("AppLogo")
                    .resizable()
                    .scaledToFill()
                    .frame(width: 100, height: 100)
                    .clipShape(RoundedRectangle(cornerRadius: 24, style: .continuous))

                VStack(spacing: 6) {
                    Text("Camping")
                        .font(.largeTitle.bold())

                    Text("Wilderness Survival Guide")
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                }
            }
            .padding(.top, 40)
            .padding(.bottom, 32)

            // Features
            ScrollView {
                VStack(spacing: 20) {
                    featureRow(
                        icon: "wifi.slash",
                        color: .blue,
                        title: "Works Offline",
                        description: "All survival information is stored locally. No internet required."
                    )

                    featureRow(
                        icon: "clock.badge.exclamationmark",
                        color: .orange,
                        title: "Quick Access",
                        description: "Find critical information fast when every second counts."
                    )

                    featureRow(
                        icon: "magnifyingglass",
                        color: .purple,
                        title: "Powerful Search",
                        description: "Search across all topics, tags, and content instantly."
                    )

                    featureRow(
                        icon: "book.closed.fill",
                        color: .green,
                        title: "Comprehensive Guide",
                        description: "12 categories covering shelter, water, fire, first aid, and more."
                    )
                }
                .padding(.horizontal, 24)
            }

            Spacer()

            // Footer
            VStack(spacing: 16) {
                Button {
                    dismiss()
                } label: {
                    Text(isFirstLaunch ? "Get Started" : "Done")
                        .font(.headline)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 16)
                        .background(Color.accentColor)
                        .foregroundStyle(.white)
                        .clipShape(RoundedRectangle(cornerRadius: 14, style: .continuous))
                }

                Text("For educational purposes only. Not a substitute for professional training.")
                    .font(.caption)
                    .foregroundStyle(.tertiary)
                    .multilineTextAlignment(.center)
            }
            .padding(.horizontal, 24)
            .padding(.bottom, 30)
        }
        .background(Color(.systemGroupedBackground))
        .interactiveDismissDisabled(isFirstLaunch)
    }

    private func featureRow(icon: String, color: Color, title: String, description: String) -> some View {
        HStack(spacing: 16) {
            Image(systemName: icon)
                .font(.title2)
                .foregroundStyle(.white)
                .frame(width: 50, height: 50)
                .background(color.gradient)
                .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))

            VStack(alignment: .leading, spacing: 2) {
                Text(title)
                    .font(.headline)

                Text(description)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            }

            Spacer()
        }
    }
}

#Preview {
    OnboardingView(isFirstLaunch: true)
}
