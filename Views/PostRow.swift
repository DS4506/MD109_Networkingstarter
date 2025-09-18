import SwiftUI

struct PostRow: View {
    let post: Post

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack(alignment: .firstTextBaseline) {
                Text(post.title.capitalized)
                    .font(.headline)
                    .foregroundStyle(.primary)
                Spacer(minLength: 8)
                Tag("U\(post.userId)")
            }

            Text(post.body)
                .font(.subheadline)
                .foregroundStyle(.secondary)
                .lineLimit(2)

            Divider().opacity(0.15)

            HStack {
                Image(systemName: "clock.arrow.2.circlepath")
                Text("Pull to refresh for latest").font(.caption)
                Spacer()
                Image(systemName: "chevron.right")
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }
            .foregroundStyle(.secondary)
            .font(.caption)
        }
        .padding(14)
        .background(
            RoundedRectangle(cornerRadius: 16, style: .continuous)
                .fill(.ultraThinMaterial)
                .shadow(color: .black.opacity(0.08), radius: 8, x: 0, y: 4)
        )
        .overlay(
            RoundedRectangle(cornerRadius: 16, style: .continuous)
                .strokeBorder(
                    LinearGradient(
                        colors: [Color(.systemTeal).opacity(0.4), Color(.systemIndigo).opacity(0.4)],
                        startPoint: .topLeading, endPoint: .bottomTrailing
                    ),
                    lineWidth: 1
                )
        )
        .padding(.horizontal)
        .accessibilityElement(children: .combine)
        .accessibilityLabel("\(post.title). \(post.body)")
    }
}

struct Tag: View {
    var text: String
    init(_ text: String) { self.text = text }

    var body: some View {
        Text(text)
            .font(.caption2)
            .padding(.horizontal, 8)
            .padding(.vertical, 4)
            .background(
                Capsule().fill(
                    LinearGradient(colors: [Color(.systemIndigo), Color(.systemTeal)],
                                   startPoint: .leading, endPoint: .trailing)
                )
            )
            .foregroundStyle(.white)
            .accessibilityHidden(true)
    }
}
