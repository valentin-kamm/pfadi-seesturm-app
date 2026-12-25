//
//  AppTab.swift
//  seesturm-model
//
//  Created by Valentin Kamm on 23.12.2026.
//

public enum AppTab: Hashable, Sendable {
    
    case home
    case aktuell
    case anlaesse
    case mehr
    case account
}

extension AppTab {
    
    public var title: String {
        
        switch self {
        case .home: "Home"
        case .aktuell: "Aktuell"
        case .anlaesse: "Anlässe"
        case .mehr: "Mehr"
        case .account: "Account"
        }
    }
    
    var destinationType: any TabDestination.Type {
        
        switch self {
        case .home: HomeDestination.self
        case .aktuell: AktuellDestination.self
        case .anlaesse: AnlaesseDestination.self
        case .mehr: MehrDestination.self
        case .account: AccountDestination.self
        }
    }
    
    #if os(Android)
    // all tabs in display order for the NavigationBar
    public static let all: [AppTab] = [.home, .aktuell, .anlaesse, .mehr, .account]
    // Navigation 3 needs a string ID per screen to keep that screen's scroll positions and text input, for example across rotation
    public var key: String { String(reflecting: self) }
    #endif
}
