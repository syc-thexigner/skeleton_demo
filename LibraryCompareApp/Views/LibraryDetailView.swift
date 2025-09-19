import SwiftUI

struct LibraryDetailView: View {
    let library: Library
    @StateObject private var libraryStore = LibraryStore()

    var body: some View {
        NavigationView {
            ScrollView {
                if libraryStore.isLoading {
                    ShimmerView()
                        .padding()
                } else {
                    VStack(spacing: 20) {
                        // Header Section
                        HeaderView(library: library)

                        // Stats Section
                        StatsView(library: library)

                        // Details Section
                        DetailsView(library: library)

                        // GitHub Link
                        GitHubLinkView(library: library)

                        Spacer(minLength: 100)
                    }
                    .padding()
                }
            }
            .navigationTitle(library.name)
            .navigationBarTitleDisplayMode(.large)
        }
    }
}

struct HeaderView: View {
    let library: Library

    var body: some View {
        VStack(spacing: 16) {
            // Library Icon and Name
            HStack {
                Circle()
                    .fill(Color(library.color))
                    .frame(width: 60, height: 60)
                    .overlay(
                        Text(String(library.name.prefix(2)))
                            .font(.title2)
                            .fontWeight(.bold)
                            .foregroundColor(.white)
                    )

                VStack(alignment: .leading) {
                    Text(library.name)
                        .font(.title)
                        .fontWeight(.bold)

                    Text(library.category)
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                }

                Spacer()
            }

            // Description
            Text(library.description)
                .font(.body)
                .foregroundColor(.secondary)
                .multilineTextAlignment(.leading)
        }
        .padding()
        .background(
            RoundedRectangle(cornerRadius: 16)
                .fill(Color(.systemGray6))
        )
    }
}

struct StatsView: View {
    let library: Library

    var body: some View {
        VStack(spacing: 16) {
            Text("Repository Stats")
                .font(.headline)
                .frame(maxWidth: .infinity, alignment: .leading)

            LazyVGrid(columns: [
                GridItem(.flexible()),
                GridItem(.flexible())
            ], spacing: 16) {
                StatCard(
                    title: "Stars",
                    value: library.formattedStars,
                    icon: "star.fill",
                    color: .yellow
                )

                StatCard(
                    title: "Forks",
                    value: library.formattedForks,
                    icon: "arrow.branch",
                    color: .blue
                )

                StatCard(
                    title: "Issues",
                    value: "\(library.openIssues)",
                    icon: "exclamationmark.circle",
                    color: .red
                )

                StatCard(
                    title: "Language",
                    value: library.language,
                    icon: "chevron.left.forwardslash.chevron.right",
                    color: .green
                )
            }
        }
        .padding()
        .background(
            RoundedRectangle(cornerRadius: 16)
                .fill(Color(.systemGray6))
        )
    }
}

struct StatCard: View {
    let title: String
    let value: String
    let icon: String
    let color: Color

    var body: some View {
        VStack(spacing: 8) {
            Image(systemName: icon)
                .font(.title2)
                .foregroundColor(color)

            Text(value)
                .font(.title3)
                .fontWeight(.bold)

            Text(title)
                .font(.caption)
                .foregroundColor(.secondary)
        }
        .frame(maxWidth: .infinity)
        .padding()
        .background(
            RoundedRectangle(cornerRadius: 12)
                .fill(Color(.systemBackground))
                .shadow(color: .black.opacity(0.05), radius: 2)
        )
    }
}

struct DetailsView: View {
    let library: Library

    var body: some View {
        VStack(spacing: 16) {
            Text("Details")
                .font(.headline)
                .frame(maxWidth: .infinity, alignment: .leading)

            VStack(spacing: 12) {
                DetailRow(title: "License", value: library.license)
                DetailRow(title: "Last Updated", value: library.lastUpdated)
            }
        }
        .padding()
        .background(
            RoundedRectangle(cornerRadius: 16)
                .fill(Color(.systemGray6))
        )
    }
}

struct DetailRow: View {
    let title: String
    let value: String

    var body: some View {
        HStack {
            Text(title)
                .fontWeight(.medium)

            Spacer()

            Text(value)
                .foregroundColor(.secondary)
        }
        .padding(.vertical, 4)
    }
}

struct GitHubLinkView: View {
    let library: Library

    var body: some View {
        Link(destination: URL(string: library.githubURL)!) {
            HStack {
                Image(systemName: "link.circle.fill")
                    .font(.title2)

                Text("View on GitHub")
                    .font(.headline)

                Spacer()

                Image(systemName: "arrow.up.right.circle")
                    .font(.title2)
            }
            .foregroundColor(.white)
            .padding()
            .background(
                RoundedRectangle(cornerRadius: 12)
                    .fill(Color.blue.gradient)
            )
        }
    }
}

#Preview {
    LibraryDetailView(library: Library(
        name: "Alamofire",
        description: "Elegant HTTP Networking in Swift",
        githubURL: "https://github.com/Alamofire/Alamofire",
        stars: 42120,
        forks: 7638,
        openIssues: 46,
        language: "Swift",
        license: "MIT",
        lastUpdated: "Sep 19, 2025",
        category: "Networking",
        color: "blue"
    ))
}