//
//  AppDestinations.swift
//  seesturm-model
//
//  Created by Valentin Kamm on 23.12.2026.
//

public enum AppRoute: Hashable {
    
    case home([HomeDestination])
    case aktuell([AktuellDestination])
    case anlaesse([AnlaesseDestination])
    case mehr([MehrDestination])
    case account([AccountDestination])
}

public enum HomeDestination: Hashable {
    
    case test
}

public enum AktuellDestination: Hashable {
    
    case test
}

public enum AnlaesseDestination: Hashable {
    
    case test
}

public enum MehrDestination: Hashable {
    
    case test
}

public enum AccountDestination: Hashable {
    
    case test
}

// A destination type that belongs to exactly one tab and one stack.
// contains information about which tab it is and where this tab's back stack lives in the navigation state
protocol TabDestination {
    
    static var tab: AppTab { get }
    static var stack: WritableKeyPath<NavigationState, [Self]> { get }
}

extension HomeDestination: TabDestination {
    
    static var tab: AppTab { .home }
    static var stack: WritableKeyPath<NavigationState, [HomeDestination]> { \.home }
}

extension AktuellDestination: TabDestination {
    
    static var tab: AppTab { .aktuell }
    static var stack: WritableKeyPath<NavigationState, [AktuellDestination]> { \.aktuell }
}

extension AnlaesseDestination: TabDestination {
    
    static var tab: AppTab { .anlaesse }
    static var stack: WritableKeyPath<NavigationState, [AnlaesseDestination]> { \.anlaesse }
}

extension MehrDestination: TabDestination {
    
    static var tab: AppTab { .mehr }
    static var stack: WritableKeyPath<NavigationState, [MehrDestination]> { \.mehr }
}

extension AccountDestination: TabDestination {
    
    static var tab: AppTab { .account }
    static var stack: WritableKeyPath<NavigationState, [AccountDestination]> { \.account }
}

// Navigation 3 identifies each screen by a string (its contentKey), which it uses to keep the
// screen's saved UI state, for example across rotation.
// String(reflecting:) includes module and type, e.g. "SeesturmModel.HomeDestination.aktuellDetail(postId: 42)",
// so the same case in two tabs (Home and Aktuell both have aktuellDetail) never collides.
#if os(Android)
extension HomeDestination { public var key: String { String(reflecting: self) } }
extension AktuellDestination { public var key: String { String(reflecting: self) } }
extension AnlaesseDestination { public var key: String { String(reflecting: self) } }
extension MehrDestination { public var key: String { String(reflecting: self) } }
extension AccountDestination { public var key: String { String(reflecting: self) } }
#endif
