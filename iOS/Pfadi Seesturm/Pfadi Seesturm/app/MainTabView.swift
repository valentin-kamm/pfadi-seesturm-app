//
//  MainTabView.swift
//  Pfadi Seesturm
//
//  Created by Valentin Kamm on 23.12.2026.
//

import SwiftUI
import SeesturmModel

struct MainTabView: View {
    
    @Environment(AppNavigation.self) private var navigation
    
    init() {}
    
    var body: some View {
        TabView(selection: navigation.selectedTab) {
            
            tab(navigation.home) {
                HomeView()
            } destination: {
                HomeRouting(destination: $0)
            }
            
            tab(navigation.aktuell) {
                AktuellView()
            } destination: {
                AktuellRouting(destination: $0)
            }
            
            tab(navigation.anlaesse) {
                AnlaesseView()
            } destination: {
                AnlaesseRouting(destination: $0)
            }
            
            tab(navigation.mehr) {
                MehrView()
            } destination: {
                MehrRouting(destination: $0)
            }
            
            tab(navigation.account) {
                AccountView()
            } destination: {
                AccountRouting(destination: $0)
            }
        }
    }
    
    private func tab<Destination: Hashable, Root: View, Screen: View>(
        _ stack: TabStack<Destination>,
        @ViewBuilder root: () -> Root,
        @ViewBuilder destination: @escaping (Destination) -> Screen
    ) -> some TabContent<AppTab> {
        
        let rootScreen = root()
        
        return Tab(
            stack.tab.title,
            image: navigation.selectedTab.wrappedValue == stack.tab ? stack.tab.selectedIcon : stack.tab.icon,
            value: stack.tab
        ) {
            NavigationStack(path: stack.path) {
                rootScreen
                    .navigationDestination(for: Destination.self, destination: destination)
            }
        }
    }
}

private extension AppTab {
    
    var icon: String {
        switch self {
        case .home:
            "tent"
        case .aktuell:
            "newspaper"
        case .anlaesse:
            "calendar-dots"
        case .mehr:
            "dots-three-circle"
        case .account:
            "user-circle"
        }
    }
    
    var selectedIcon: String {
        switch self {
        case .home:
            "tent-fill"
        case .aktuell:
            "newspaper-fill"
        case .anlaesse:
            "calendar-dots-fill"
        case .mehr:
            "dots-three-circle-fill"
        case .account:
            "user-circle-fill"
        }
    }
}
