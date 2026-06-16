import SwiftUI
import Combine

struct Settings: View {
    @EnvironmentObject var settingsInfo: DefaultsClass
    
    var body: some View {
        
            Form {
                
                Toggle(isOn: $settingsInfo.hardPress)
                {Text("Hard Impacts")}
                
                Toggle(isOn: $settingsInfo.darkMode)
                {Text("Dark Mode")}
                
                Toggle(isOn: $settingsInfo.fourthRow)
                {Text("Fourth Row (Only for high IQ people)")}
                
                MarksPicker()
                
                ThemePicker(selection: $settingsInfo.themeColor)
                
            }
            .navigationTitle("Settings")
    }
}

struct ThemeView: View {
    let theme: Theme
    
    var body: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 6)
                .fill(theme.mainColor)

            Text(theme.name)
                .padding(4)
        }
        .foregroundColor(theme.accentColor)
        .fixedSize(horizontal: false, vertical: true)
    }
}

struct ThemePicker: View {
    @Binding var selection: Theme
    
    var body: some View {
        Picker("Theme", selection: $selection) {
            ForEach(Theme.allCases) { theme in
                ThemeView(theme: theme)
                    .tag(theme)
            }
        }
        .pickerStyle(.inline)
    }
}

struct MarksPicker: View {
    @EnvironmentObject var settingsInfo:DefaultsClass
    
    let formatter: NumberFormatter = {
            let formatter = NumberFormatter()
            formatter.numberStyle = .decimal
            return formatter
        }()
    
    var body: some View {
        if settingsInfo.fourthRow {
            VStack(alignment: .leading) {
                Text("Total Marks: \(String(format: "%.0f", settingsInfo.totalMarks))")
                
                Slider(
                    value: $settingsInfo.totalMarks,
                    in: 10...100,
                    step: 5
                ) {
                    Text("Marks: \(settingsInfo.totalMarks)")
                } minimumValueLabel: {
                    Text("10")
                } maximumValueLabel: {
                    Text("100")
                }
            }
        }
    }
    
    func isnum(num: String) -> Bool {
        if let _ = Float(num) {
            return true
        } else {
            return false
        }
    }
}

struct Settings_Previews: PreviewProvider {
    static var previews: some View {
        NavigationView {
            Settings()
        }
        .environmentObject(DefaultsClass())
    }
}
