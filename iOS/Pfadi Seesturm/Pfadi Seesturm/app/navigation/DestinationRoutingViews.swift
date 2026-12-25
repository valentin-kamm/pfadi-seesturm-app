//
//  DestinationRoutingViews.swift
//  seesturm-model
//
//  Created by Valentin Kamm on 23.12.2026.
//

import SwiftUI
import SeesturmModel

struct HomeRouting: View {
    
    private let destination: HomeDestination
    
    init(destination: HomeDestination) {
        self.destination = destination
    }
    
    var body: some View {
        switch destination {
        case .test:
            Text("Home Test")
        }
    }
}

struct AktuellRouting: View {
    
    private let destination: AktuellDestination
    
    init(destination: AktuellDestination) {
        self.destination = destination
    }
    
    var body: some View {
        switch destination {
        case .test:
            Text("Aktuell Test")
        }
    }
}

struct AnlaesseRouting: View {
    
    private let destination: AnlaesseDestination
    
    init(destination: AnlaesseDestination) {
        self.destination = destination
    }
    
    var body: some View {
        switch destination {
        case .test:
            Text("Anlässe Test")
        }
    }
}

struct MehrRouting: View {
    
    private let destination: MehrDestination
    
    init(destination: MehrDestination) {
        self.destination = destination
    }
    
    var body: some View {
        switch destination {
        case .test:
            Text("Mehr Test")
        }
    }
}

struct AccountRouting: View {
    
    private let destination: AccountDestination
    
    init(destination: AccountDestination) {
        self.destination = destination
    }
    
    var body: some View {
        switch destination {
        case .test:
            Text("Account Test")
        }
    }
}
