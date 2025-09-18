// NetworkingStarter/ContentView.swift
import SwiftUI

struct ContentView: View {
    @StateObject private var vm = PostsViewModel()

    // Changes the filter and immediately refetches
    private var userFilterBinding: Binding<Int?> {
        Binding(
            get: { vm.selectedUserId },
            set: { newValue in
                vm.selectedUserId = newValue
                Task { await vm.load() }
            }
        )
    }

    var body: some View {
        // Use NavigationView for widest compatibility
        NavigationView {
            ZStack {
                LinearGradient(
                    gradient: Gradient(colors: [
                        Color(.systemIndigo).opacity(0.25),
                        Color(.systemTeal).opacity(0.15)
                    ]),
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
                .ignoresSafeArea()

                content
                    .animation(.default, value: vm.state)
            }
            .navigationBarTitle("Posts Viewer", displayMode: .inline)
            .toolbar {
                ToolbarItem(placement: .principal) {
                    VStack(spacing: 2) {
                        Text("Posts Viewer").font(.headline)
                        Text(vm.selectedUserId == nil ? "All users" : "User \(vm.selectedUserId!)")
                            .font(.caption)
                            .foregroundColor(.secondary)
                    }
                }
            }
        }
        .task { await vm.load() } // iOS 15+
    }

    // MARK: - Body content driven by state
    @ViewBuilder
    private var content: some View {
        switch vm.state {
        case .idle, .loading:
            VStack(spacing: 24) {
                ProgressView()
                Text("Loading posts...")
                    .font(.subheadline)
                    .foregroundColor(.secondary)
            }
            .padding()

        case .failed(let netError):
            // NetError -> String
            ErrorView(message: netError.errorDescription ?? "Something went wrong") {
                Task { await vm.load() }
            }
            .padding()

        case .loaded:
            VStack(spacing: 8) {
                // Segmented filter (All, 1–5)
                FilterPicker(selected: userFilterBinding)

                if vm.posts.isEmpty {
                    ContentStateCard(
                        title: "No posts",
                        subtitle: "Try another user filter or pull to refresh."
                    )
                    .padding(.horizontal)
                } else {
                    List(vm.posts) { post in
                        PostRow(post: post)
                            .listRowBackground(Color.clear)
                            // If this line errors in your toolchain, delete it:
                            // .listRowSeparator(.hidden)
                            .padding(.vertical, 4)
                    }
                    .listStyle(.plain)
                    .refreshable { await vm.load() } // iOS 15+
                }
            }
            .padding(.top, 8)
        }
    }
}

// Classic previews
struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
    }
}
