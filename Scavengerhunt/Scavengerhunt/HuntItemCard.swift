import SwiftUI

struct HuntItemCard: View {
    @Binding var item: HuntItem
    @State private var showingPhotoPicker = false

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {

            // Accent bar for modern UI
            Rectangle()
                .fill(Color.blue)
                .frame(width: 50, height: 4)
                .cornerRadius(2)

            Text(item.clue)   // ← FIXED HERE
                .font(.title3.bold())
                .foregroundColor(.white)

            Text(item.hint)
                .foregroundColor(.gray)

            Button("Take Photo") {
                showingPhotoPicker = true
            }
            .buttonStyle(.borderedProminent)
            .tint(.blue)
        }
        .modifier(HuntCardStyle())
        .sheet(isPresented: $showingPhotoPicker) {
            PhotosModal(item: $item)
        }
    }
}

