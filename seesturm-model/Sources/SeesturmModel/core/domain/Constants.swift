//
//  Constants.swift
//  seesturm-model
//
//  Created by Valentin Kamm on 22.12.2026.
//

enum Constants {
    
    static let isDebug: Bool = {
        #if DEBUG
        true
        #else
        false
        #endif
    }()
}
