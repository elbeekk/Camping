import SwiftUI

struct HomeView: View {
    let categories = SurvivalData.categories
    @State private var showingSearch = false
    @State private var showingEmergencyHelp = false
    @State private var showingDisclaimer = false
    @State private var showingAbout = false

    var body: some View {
        ScrollView {
            VStack(spacing: 20) {
                // Hero Card
                heroCard

                // Quick Actions
                quickActionsSection

                // Categories
                categoriesSection
            }
            .padding(.horizontal)
            .padding(.bottom, 20)
        }
        .background(Color(.systemGroupedBackground))
        .navigationTitle("Survival Guide")
        .toolbar {
            ToolbarItem(placement: .navigationBarLeading) {
                Button {
                    showingAbout = true
                } label: {
                    Image(systemName: "info.circle")
                        .fontWeight(.medium)
                }
            }

            ToolbarItem(placement: .navigationBarTrailing) {
                Button {
                    showingSearch = true
                } label: {
                    Image(systemName: "magnifyingglass")
                        .fontWeight(.medium)
                }
            }
        }
        .sheet(isPresented: $showingSearch) {
            SearchView()
        }
        .sheet(isPresented: $showingEmergencyHelp) {
            EmergencyHelpView()
        }
        .sheet(isPresented: $showingDisclaimer) {
            DisclaimerView()
        }
        .sheet(isPresented: $showingAbout) {
            OnboardingView(isFirstLaunch: false)
                .presentationDetents([.large])
                .presentationDragIndicator(.visible)
        }
    }

    private var heroCard: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                Image(systemName: "heart.text.square.fill")
                    .font(.system(size: 40))
                    .foregroundStyle(.white)
                    .symbolRenderingMode(.hierarchical)
                Spacer()
            }

            Text("Stay Calm")
                .font(.title.bold())
                .foregroundStyle(.white)

            Text("You Will Be Found")
                .font(.title3)
                .foregroundStyle(.white.opacity(0.9))

            Text("Offline survival guide with essential wilderness safety information.")
                .font(.subheadline)
                .foregroundStyle(.white.opacity(0.8))
                .padding(.top, 2)
        }
        .padding(20)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(
            LinearGradient(
                colors: [Color.accentColor, Color.accentColor.opacity(0.8)],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
        )
        .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
    }

    private var quickActionsSection: some View {
        VStack(spacing: 12) {
            Button {
                showingEmergencyHelp = true
            } label: {
                HStack(spacing: 14) {
                    Image(systemName: "exclamationmark.triangle.fill")
                        .font(.title2)
                        .foregroundStyle(.white)
                        .frame(width: 36, height: 36)
                        .background(Color.red)
                        .clipShape(RoundedRectangle(cornerRadius: 8, style: .continuous))

                    VStack(alignment: .leading, spacing: 2) {
                        Text("Emergency Help")
                            .font(.headline)
                            .foregroundStyle(.primary)
                        Text("When to seek immediate help")
                            .font(.caption)
                            .foregroundStyle(.secondary)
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
            .buttonStyle(.plain)

            Button {
                showingDisclaimer = true
            } label: {
                HStack(spacing: 14) {
                    Image(systemName: "info.circle.fill")
                        .font(.title2)
                        .foregroundStyle(.white)
                        .frame(width: 36, height: 36)
                        .background(Color.blue)
                        .clipShape(RoundedRectangle(cornerRadius: 8, style: .continuous))

                    VStack(alignment: .leading, spacing: 2) {
                        Text("Safety Disclaimer")
                            .font(.headline)
                            .foregroundStyle(.primary)
                        Text("Important safety information")
                            .font(.caption)
                            .foregroundStyle(.secondary)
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
            .buttonStyle(.plain)
        }
    }

    private var categoriesSection: some View {
        VStack(alignment: .leading, spacing: 14) {
            Text("Categories")
                .font(.title2.bold())
                .padding(.leading, 4)

            LazyVStack(spacing: 10) {
                ForEach(categories) { category in
                    NavigationLink(destination: CategoryDetailView(category: category)) {
                        CategoryCard(category: category)
                    }
                    .buttonStyle(.plain)
                }
            }
        }
    }
}

#Preview {
    NavigationStack {
        HomeView()
    }
}
