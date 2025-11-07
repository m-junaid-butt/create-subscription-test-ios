//
//  Theme.swift
//  CreateSubscription
//
//  Created by Junaid Butt on 06/11/2025.
//

import Foundation
import SwiftUI

enum Theme {
    // Colors that exist in your asset catalog
    static let baseWhite       = Color("baseWhite")
    static let baseBlack       = Color("baseBlack")
    static let backgroundPage  = Color("backgroundPage")
    static let neutral25       = Color("neutral25")
    static let neutral80       = Color("neutral80")
    static let neutral100      = Color("neutral100")
    static let neutral200      = Color("neutral200")
    static let neutral400      = Color("neutral400")
    static let neutral500      = Color("neutral500")
    static let primaryBlue     = Color("primaryBlue")
    
    // Semantic mapping
    static let accent   = primaryBlue
    static let bg       = backgroundPage
    static let surface  = baseWhite
    static let text     = baseBlack
    static let dropdownText = neutral400
    static let textMuted = neutral500
    static let divider  = neutral100
    
    enum Spacing { static let xs: CGFloat = 4; static let s: CGFloat = 8; static let m: CGFloat = 12; static let l: CGFloat = 16; static let xl: CGFloat = 24; static let xxl: CGFloat = 32 }
    
    enum Radius  { static let s: CGFloat = 8; static let m: CGFloat = 12; static let l: CGFloat = 16; static let xl: CGFloat = 20 }
    
    struct TypeScale {
        static let h1    = Font.system(size: 24, weight: .semibold)
        static let title = Font.system(size: 18, weight: .semibold)
        static let body  = Font.system(size: 16)
        static let label = Font.system(size: 15, weight: .medium)
        static let save = Font.system(size: 18, weight: .medium)
        static let done = Font.system(size: 18, weight: .medium)
        static let foot  = Font.system(size: 13)
        static let small = Font.system(size: 12)
    }
    // Metrics
    enum Metrics {
        enum Layout {
            static let screenHPad: CGFloat   = 16
            static let sectionPad: CGFloat   = 16
            static let sectionRadius: CGFloat = 16
            static let genericFieldHeight: CGFloat = 44
            static let genericPadding: CGFloat = 16
        }
        enum Row {
            static let height: CGFloat = 60
            static let listHeight: CGFloat = 48
            static let gap: CGFloat    = 0
        }
        enum Icon {
            static let service: CGFloat = 48
            static let close: CGFloat   = 44
            static let chevron: CGFloat = 18
            static let refresh: CGFloat = 18
            static let sheet: CGFloat = 30
            static let check: CGFloat = 18 
        }
        enum Chip {
            static let radius: CGFloat = 10
            static let vPad: CGFloat   = 6
            static let hPad: CGFloat   = 10
        }
    }
    
}

