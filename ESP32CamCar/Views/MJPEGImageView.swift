import SwiftUI

struct MJPEGImageView: View {
    let apiService: CarAPIService
    @Binding var highRes: Bool

    @State private var currentImage: UIImage?
    @State private var timer: Timer?

    var body: some View {
        Group {
            if let image = currentImage {
                Image(uiImage: image)
                    .resizable()
                    .aspectRatio(contentMode: .fit)
            } else {
                ZStack {
                    Color.black
                    ProgressView()
                        .tint(.white)
                }
                .aspectRatio(4.0 / 3.0, contentMode: .fit)
            }
        }
        .clipShape(RoundedRectangle(cornerRadius: 8))
        .onAppear { startPolling() }
        .onDisappear { stopPolling() }
        .onChange(of: highRes) {
            currentImage = nil
        }
    }

    private func startPolling() {
        timer = Timer.scheduledTimer(withTimeInterval: 0.1, repeats: true) { _ in
            apiService.fetchImage(highRes: highRes) { image in
                DispatchQueue.main.async {
                    if let image = image {
                        currentImage = image
                    }
                }
            }
        }
    }

    private func stopPolling() {
        timer?.invalidate()
        timer = nil
    }
}
