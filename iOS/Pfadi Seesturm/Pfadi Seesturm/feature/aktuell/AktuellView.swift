//
//  AktuellView.swift
//  Pfadi Seesturm
//
//  Created by Valentin Kamm on 25.12.2026.
//

import SwiftUI
import SeesturmModel

struct AktuellView: View {
    
    var body: some View {
        NavigationLink("Aktuell: Navigieren", value: AktuellDestination.test)
    }
}
