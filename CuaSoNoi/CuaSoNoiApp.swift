import SwiftUI

@main
struct ExitLagApp: App {
    var body: some Scene {
        WindowGroup {
            ExitLagDashboard()
                .preferredColorScheme(.dark)
        }
    }
}
