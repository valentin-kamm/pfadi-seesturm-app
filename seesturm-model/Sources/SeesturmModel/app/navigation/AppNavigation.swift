//
//  AppNavigation.swift
//  seesturm-model
//
//  Created by Valentin Kamm on 23.12.2026.
//

import Observation
import SkipFuse
#if os(iOS)
import SwiftUI
#endif

@MainActor
@Observable
public final class AppNavigation {
    
    private var state = NavigationState()
    
    public init() {}
    
    // to navigate to any screen in the app with any back stack
    public func navigate(to route: AppRoute) {
        switch route {
        case .home(let path): show(path)
        case .aktuell(let path): show(path)
        case .anlaesse(let path): show(path)
        case .mehr(let path): show(path)
        case .account(let path): show(path)
        }
    }
    
    private func show<Destination: TabDestination>(_ path: [Destination]) {
        
        state[keyPath: Destination.stack] = path
        state.selectedTab = Destination.tab
    }
}

#if os(iOS)
// SwiftUI's NavigationStack requires a binding
public struct TabStack<Destination: Hashable> {
    
    public let tab: AppTab
    public let path: Binding<[Destination]>
}

extension AppNavigation {
    
    // binding for the currently selected tab for TabView
    public var selectedTab: Binding<AppTab> {
        Bindable(self).state.selectedTab
    }
    
    // the five TabStacks for the five tabs and their back stacks
    public var home: TabStack<HomeDestination> { tabStack() }
    public var aktuell: TabStack<AktuellDestination> { tabStack() }
    public var anlaesse: TabStack<AnlaesseDestination> { tabStack() }
    public var mehr: TabStack<MehrDestination> { tabStack() }
    public var account: TabStack<AccountDestination> { tabStack() }
    
    // converts information from the destination into a object that can be used by the SwiftUI UI
    private func tabStack<Destination: TabDestination>() -> TabStack<Destination> {
        
        return TabStack(
            tab: Destination.tab,
            path: Bindable(self).state[dynamicMember: Destination.stack]
        )
    }
}
#endif

#if os(Android)
extension AppNavigation {
    
    // to easily observe the currently selected tab
    public var selectedTab: AppTab { state.selectedTab }
    
    // to easily observe the respective back stacks
    public var homePath: [HomeDestination] { state.home }
    public var aktuellPath: [AktuellDestination] { state.aktuell }
    public var anlaessePath: [AnlaesseDestination] { state.anlaesse }
    public var mehrPath: [MehrDestination] { state.mehr }
    public var accountPath: [AccountDestination] { state.account }
    
    // For the NavigationBar. Tapping the selected tab again pops it to its root, like on iOS.
    public func select(_ tab: AppTab) {
        
        if tab == selectedTab {
            removeAll(tab.destinationType)
        }
        else {
            state.selectedTab = tab
        }
    }
    
    // functions to navigate to a new screen within a tab
    public func push(_ destination: HomeDestination) { append(destination) }
    public func push(_ destination: AktuellDestination) { append(destination) }
    public func push(_ destination: AnlaesseDestination) { append(destination) }
    public func push(_ destination: MehrDestination) { append(destination) }
    public func push(_ destination: AccountDestination) { append(destination) }
    
    // to go back to the previous screen if one is not already at the root
    // before exiting the app, one always goes back to home (android ux best practice)
    public func goBack() {
        
        if depth(state.selectedTab.destinationType) > 0 {
            removeLast(state.selectedTab.destinationType)
        }
        else {
            state.selectedTab = .home
        }
    }
    
    private func append<Destination: TabDestination>(_ destination: Destination) {
        
        state[keyPath: Destination.stack].append(destination)
        state.selectedTab = Destination.tab
    }
    
    private func removeAll<Destination: TabDestination>(_: Destination.Type) {
        
        guard !state[keyPath: Destination.stack].isEmpty else {
            return
        }
        state[keyPath: Destination.stack].removeAll()
    }
    
    private func removeLast<Destination: TabDestination>(_: Destination.Type) {
        
        guard !state[keyPath: Destination.stack].isEmpty else {
            return
        }
        state[keyPath: Destination.stack].removeLast()
    }
    
    private func depth<Destination: TabDestination>(_: Destination.Type) -> Int {
        
        state[keyPath: Destination.stack].count
    }
}
#endif
