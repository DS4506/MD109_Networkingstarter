import SwiftUI

struct FilterPicker: View {
    @Binding var selected: Int?

    private let users: [Int?] = [nil, 1, 2, 3, 4, 5]

    var body: some View {
        Picker("User", selection: $selected) {
            Text("All").tag(Int?.none)
            ForEach(users.dropFirst(), id: \.self) { id in
                Text("User \(id!)").tag(Int?.some(id!))
            }
        }
        .pickerStyle(.segmented)
        .padding(.horizontal)
        .accessibilityLabel("Filter by user")
    }
}
