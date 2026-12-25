//
//  MehrView.swift
//  Pfadi Seesturm
//
//  Created by Valentin Kamm on 25.12.2026.
//

import SwiftUI
import SeesturmModel

struct MehrView: View {
    
    var body: some View {
        NavigationLink("Mehr: Navigieren", value: MehrDestination.test)
    }
}
