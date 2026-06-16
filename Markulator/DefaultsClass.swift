import Foundation

class DefaultsClass: ObservableObject {
    
    private var defaults = UserDefaults.standard
    private let darkModeKey = "Dark Mode"
    private let hardPressKey = "Hard Press"
    private let themeColorKey = "Theme"
    private let fourthRowKey = "Fourth Row"
    private let totalMarksKey = "Total Marks"
    
    @Published var darkMode: Bool = true {
        didSet{
            defaults.set(darkMode, forKey: darkModeKey)
        }
    }
    
    @Published var fourthRow: Bool = false {
        didSet{
            defaults.set(fourthRow, forKey: fourthRowKey)
        }
    }
    
    @Published var hardPress: Bool = true {
        didSet{
            defaults.set(hardPress, forKey: hardPressKey)
        }
    }
    
    @Published var themeColor: Theme = Theme.orange {
        didSet{
            defaults.set(themeColor.rawValue, forKey: themeColorKey)
        }
    }
    
    @Published var totalMarks: Double = 10.0 {
        didSet{
            defaults.set(totalMarks, forKey: totalMarksKey)
        }
    }
    
    init(){
        self.hardPress = defaults.bool(forKey: hardPressKey)
        self.darkMode = defaults.bool(forKey: darkModeKey)
        self.fourthRow = defaults.bool(forKey: fourthRowKey)
        self.totalMarks = defaults.double(forKey: totalMarksKey)
        
        if let rawValue = defaults.string(forKey: themeColorKey),
           let theme = Theme(rawValue: rawValue) {
            self.themeColor = theme
        } else {
            self.themeColor = Theme.orange
        }
        
        if self.totalMarks == 0 {
            self.totalMarks = 10
        }
    }
}
