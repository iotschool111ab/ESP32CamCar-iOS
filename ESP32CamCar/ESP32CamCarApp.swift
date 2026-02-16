import SwiftUI

@main
struct ESP32CamCarApp: App {
    var body: some Scene {
        WindowGroup {
            NavigationStack {
                ConnectionView()
            }
        }
    }
}
