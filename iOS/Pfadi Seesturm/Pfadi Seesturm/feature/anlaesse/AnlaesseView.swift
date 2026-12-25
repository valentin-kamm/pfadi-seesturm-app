//
//  AnlaesseView.swift
//  Pfadi Seesturm
//
//  Created by Valentin Kamm on 25.12.2026.
//

import SwiftUI
import SeesturmModel

struct AnlaesseView: View {
    
    var body: some View {
        NavigationLink("Anlässe: Navigieren", value: AnlaesseDestination.test)
    }
}
