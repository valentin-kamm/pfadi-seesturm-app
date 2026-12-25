//
//  NavigationState.swift
//  seesturm-model
//
//  Created by Valentin Kamm on 23.12.2026.
//

// The complete navigation state of the app: the selected tab and every tab's back stack.
struct NavigationState {
    
    init() {}
    
    var selectedTab: AppTab = .home
    var home: [HomeDestination] = []
    var aktuell: [AktuellDestination] = []
    var anlaesse: [AnlaesseDestination] = []
    var mehr: [MehrDestination] = []
    var account: [AccountDestination] = []
}
