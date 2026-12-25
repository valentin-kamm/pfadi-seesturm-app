//
//  HomeView.swift
//  Pfadi Seesturm
//
//  Created by Valentin Kamm on 25.12.2026.
//

import SwiftUI
import SeesturmModel

struct HomeView: View {
    
    var body: some View {
        NavigationLink("Home: Navigieren", value: HomeDestination.test)
    }
}
