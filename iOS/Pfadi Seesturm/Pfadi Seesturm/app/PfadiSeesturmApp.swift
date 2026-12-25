import SwiftUI
import SeesturmModel

@main struct PfadiSeesturmApp: App {
    
    @State private var navigation = AppNavigation()
    @State private var container = AppContainer()
        
    var body: some Scene {
        WindowGroup {
            MainTabView()
                .environment(container)
                .environment(navigation)
        }
    }
}
