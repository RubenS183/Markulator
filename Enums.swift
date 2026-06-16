import SwiftUI

enum Theme:String, CaseIterable, Codable, Identifiable{
    case normal
    case bubblegum
    case magenta
    case navy
    case orange
    case oxblood
    case poppy
    case purple
    case seafoam
    case tan
    case teal
    case yellow
//    case background
    
    var accentColor: Color {
        switch self {
        case .bubblegum, .poppy, .seafoam, .tan, .teal, .yellow:
            return .black
        case .magenta, .navy, .oxblood, .purple, .normal, .orange:
            return .white
        }
    }
    
    var mainColor: Color {
        Color(rawValue)
    }
    
    var name:String {
        rawValue.capitalized
    }
    
    var id: String {
        name
    }
}
