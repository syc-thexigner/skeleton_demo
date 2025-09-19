import SwiftUI

struct ShimmerView: View {
    var body: some View {
        VStack(spacing: 20) {
            // Header Shimmer
            ShimmerHeaderView()

            // Stats Shimmer
            ShimmerStatsView()

            // Details Shimmer
            ShimmerDetailsView()

            // GitHub Link Shimmer
            ShimmerGitHubLinkView()

            Spacer()
        }
    }
}

struct ShimmerHeaderView: View {
    var body: some View {
        VStack(spacing: 16) {
            HStack {
                // Icon shimmer
                ShimmerRectangle()
                    .frame(width: 60, height: 60)
                    .clipShape(Circle())

                VStack(alignment: .leading, spacing: 8) {
                    // Title shimmer
                    ShimmerRectangle()
                        .frame(height: 24)
                        .frame(maxWidth: 120)

                    // Category shimmer
                    ShimmerRectangle()
                        .frame(height: 16)
                        .frame(maxWidth: 80)
                }

                Spacer()
            }

            // Description shimmer
            VStack(spacing: 6) {
                ShimmerRectangle()
                    .frame(height: 16)

                ShimmerRectangle()
                    .frame(height: 16)
                    .frame(maxWidth: .infinity, alignment: .leading)

                ShimmerRectangle()
                    .frame(height: 16)
                    .frame(maxWidth: 200, alignment: .leading)
            }
        }
        .padding()
        .background(
            RoundedRectangle(cornerRadius: 16)
                .fill(Color(.systemGray6))
        )
    }
}

struct ShimmerStatsView: View {
    var body: some View {
        VStack(spacing: 16) {
            HStack {
                ShimmerRectangle()
                    .frame(width: 120, height: 20)
                Spacer()
            }

            LazyVGrid(columns: [
                GridItem(.flexible()),
                GridItem(.flexible())
            ], spacing: 16) {
                ForEach(0..<4, id: \.self) { _ in
                    ShimmerStatCard()
                }
            }
        }
        .padding()
        .background(
            RoundedRectangle(cornerRadius: 16)
                .fill(Color(.systemGray6))
        )
    }
}

struct ShimmerStatCard: View {
    var body: some View {
        VStack(spacing: 8) {
            ShimmerRectangle()
                .frame(width: 24, height: 24)
                .clipShape(Circle())

            ShimmerRectangle()
                .frame(width: 40, height: 20)

            ShimmerRectangle()
                .frame(width: 60, height: 12)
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

struct ShimmerDetailsView: View {
    var body: some View {
        VStack(spacing: 16) {
            HStack {
                ShimmerRectangle()
                    .frame(width: 80, height: 20)
                Spacer()
            }

            VStack(spacing: 12) {
                ForEach(0..<2, id: \.self) { _ in
                    ShimmerDetailRow()
                }
            }
        }
        .padding()
        .background(
            RoundedRectangle(cornerRadius: 16)
                .fill(Color(.systemGray6))
        )
    }
}

struct ShimmerDetailRow: View {
    var body: some View {
        HStack {
            ShimmerRectangle()
                .frame(width: 80, height: 16)

            Spacer()

            ShimmerRectangle()
                .frame(width: 100, height: 16)
        }
        .padding(.vertical, 4)
    }
}

struct ShimmerGitHubLinkView: View {
    var body: some View {
        HStack {
            ShimmerRectangle()
                .frame(width: 24, height: 24)
                .clipShape(Circle())

            ShimmerRectangle()
                .frame(width: 120, height: 20)

            Spacer()

            ShimmerRectangle()
                .frame(width: 24, height: 24)
                .clipShape(Circle())
        }
        .padding()
        .background(
            RoundedRectangle(cornerRadius: 12)
                .fill(Color(.systemGray5))
        )
    }
}

struct ShimmerRectangle: View {
    @State private var isAnimating = false

    var body: some View {
        Rectangle()
            .fill(
                LinearGradient(
                    colors: [
                        Color(.systemGray4),
                        Color(.systemGray3),
                        Color(.systemGray4)
                    ],
                    startPoint: .leading,
                    endPoint: .trailing
                )
            )
            .mask(
                Rectangle()
                    .fill(
                        LinearGradient(
                            colors: [
                                Color.clear,
                                Color.black,
                                Color.clear
                            ],
                            startPoint: isAnimating ? .leading : UnitPoint(x: -0.3, y: 0.5),
                            endPoint: isAnimating ? .trailing : UnitPoint(x: 0.3, y: 0.5)
                        )
                    )
            )
            .onAppear {
                withAnimation(
                    Animation
                        .linear(duration: 1.5)
                        .repeatForever(autoreverses: false)
                ) {
                    isAnimating = true
                }
            }
    }
}

struct ShimmerModifier: ViewModifier {
    @State private var isAnimating = false

    func body(content: Content) -> some View {
        content
            .overlay(
                Rectangle()
                    .fill(
                        LinearGradient(
                            colors: [
                                Color.clear,
                                Color.white.opacity(0.6),
                                Color.clear
                            ],
                            startPoint: isAnimating ? .topLeading : UnitPoint(x: -0.3, y: -0.3),
                            endPoint: isAnimating ? .bottomTrailing : UnitPoint(x: 0.3, y: 0.3)
                        )
                    )
                    .animation(
                        Animation
                            .linear(duration: 1.5)
                            .repeatForever(autoreverses: false),
                        value: isAnimating
                    )
            )
            .onAppear {
                isAnimating = true
            }
    }
}

extension View {
    func shimmer() -> some View {
        modifier(ShimmerModifier())
    }
}

#Preview {
    ShimmerView()
        .padding()
}