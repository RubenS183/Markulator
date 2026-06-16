import SwiftUI
import Foundation

struct ContentView: View {
    
    //MARK: INITIATING VARIABLES
    
    @EnvironmentObject var settingsInfo: DefaultsClass
    
    @State var marks: Float = 0.0
    @State var history: [Float] = []
    @State var avg: [Float] = [] {
        didSet {
            displayAverage = round(avg.reduce(0, +) * 100 / Float(avg.count)) / 100
        }
    }
    @State var displayAverage: Float = 0.0
    @State var percent: Bool = false
    @State var rollingPercent: Float = 0.0
    
    let paddingVal = -0.5
    
    var display: String {
        if marks.truncatingRemainder(dividingBy: 1.0) == 0{
            return String(Int(marks))
        }
        else{
            return String(marks)
        }
    }
    
    //MARK: BODY
    
    var body: some View {
            
        // Top icons
        
        VStack{
            HStack{
                NavigationLink(destination: Settings(), label: {
                    Image(systemName: "gearshape.fill")
                        .padding(.leading, 30)
                        .padding(.top, 10)
                })
                
                Spacer()
                
                NavigationLink(destination: InfoView(), label: {
                    Image(systemName: "info.circle")
                        .bold()
                        .padding(.trailing, 30)
                        .padding(.top, 10)
                })
            }
            .foregroundColor(.gray)
            .font(.title3)
                
                Spacer()
                
            if settingsInfo.fourthRow {
                
                // If the fourth row is enabled we show the average as well. Average and percent are rounded to two decimal places
                
                VStack {
                    Text("Average: \(avg == [] ? "0" : String(format: "%.2f", displayAverage))")
                        .padding(1)
                        .font(.system(size: 21))
                    
                    Text(percent ? String(format: "%.2f", rollingPercent) + "%" : display)
                        .multilineTextAlignment(.center)
                        .bold()
                        .font(.system(size: 70))
                        .padding(.bottom, 30)
                }
                
                // Otherwise we show the normal marks
                
            } else {
                Text(display)
                    .multilineTextAlignment(.center)
                    .bold()
                    .font(.system(size: 70))
                    .padding(30)
            }
            
            // There are three vertical stacks of horizontal stacks on buttons that are always there
            
            VStack {
                HStack {
                    CalcButton(content: "1", task: {buttTask(1)})
                    
                    CalcButton(content: "2", task: {buttTask(2)})
                    
                    CalcButton(content: "3", task: {buttTask(3)})
                }
                
                HStack {
                    CalcButton(content: "4", task: {buttTask(4)})
                    
                    CalcButton(content: "5", task: {buttTask(5)})
                    
                    CalcButton(content: "0.5", task: {buttTask(0.5)})
                }
                
                HStack {
                    CalcButton(content: "-1", task: {buttTask(-1)})
                    
                    CalcButton(content: "arrow.uturn.left", task: undo)
                    
                    CalcButton(content: "C", buttonColor: settingsInfo.themeColor, task: clear)
                }
                
                // If the fourth row is enabled we add it in the bottom
                
                if settingsInfo.fourthRow {
                    HStack {
                        CalcButton(content: "0.25", task: {buttTask(0.25)})
                        
                        CalcButton(content: "%", task: {percentage()})
                            .opacity(percent ? 0.5 : 1)
                        
                        CalcButton(content: "Avg", buttonColor: settingsInfo.themeColor, task: averages)
                    }
                }
            }
            .padding(5)
        }
        .persistentSystemOverlays(.hidden)
    }
    
    //MARK: FUNCTIONS
    
    /// Adds the number given to marks and sets percent to false so the marks show up again
    /// - Parameter num: Number to be added
    func buttTask(_ num: Float) {
        percent = false
        history.append(num)
        if settingsInfo.hardPress {
            UIImpactFeedbackGenerator(style: .rigid).impactOccurred()
        } else {
            UIImpactFeedbackGenerator(style: .light).impactOccurred()
        }
        marks += num
    }
    
    /// Undoes the most recently done action. 0 in the history signifies a number was added to average. It removes the number in that case otherwise it removes the last mark added
    func undo() {
        
        if history.count == 0 {
            UINotificationFeedbackGenerator().notificationOccurred(.error)
        } else {
            
            if history.last == 0 && avg.count != 0 {
                UINotificationFeedbackGenerator().notificationOccurred(.warning)
                marks = avg.removeLast()
                history.removeLast()
                percent = false
            } else {
                UINotificationFeedbackGenerator().notificationOccurred(.warning)
                marks -= history.removeLast()
            }
        }
    }
    
    /// Sets all the variables to their default values and essentially clears the slate
    func clear(){
        marks = 0
        percent = false
        history = []
        rollingPercent = 0.0
        avg = []
        UINotificationFeedbackGenerator().notificationOccurred(.success)
    }
    
    /// Adds the mark to averages array, 0 to history, sets percent to false
    func averages() {
        history.append(0)
        avg.append(marks)
        marks = 0
        impact()
        percent = false
    }
    
    /// Converts the marks to percentage out of the total and sets it to rollingAverage
    func percentage() {
        if percent {
            percent = false
            impact()
        } else {
            rollingPercent = marks / Float(settingsInfo.totalMarks) * 100
            percent = true
            impact()
        }
    }
    
    /// Used to play system haptics. If hard impacts is selected then the rigid impact occurs
    func impact() {
        if settingsInfo.hardPress {
            UIImpactFeedbackGenerator(style: .rigid).impactOccurred()
        } else {
            UIImpactFeedbackGenerator(style: .light).impactOccurred()
        }
    }
}

struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        NavigationView{
        ContentView()
    }
            .environmentObject(DefaultsClass())
            .preferredColorScheme(.dark)
            .previewDevice("iPhone 14 Pro Max")
            
    }
}

// Extracted subview for each of the number buttons

struct CalcButton: View {
    
    @EnvironmentObject var settingsInfo:DefaultsClass
    let length = 20
    let buttonHeight = (UIScreen.main.bounds.size.width - 110) / 3
    let buttonWidth = (UIScreen.main.bounds.size.width - 30) / 3
    var buttonRadius:CGFloat { buttonHeight / 2 }
    let content: String
    var buttonColor : Theme = Theme.normal
    let fontSize = 50.0
    let task: () -> Void
    
    var body: some View {
        
        Button(action : task,
               label:{
            if hasNum(num: content) {
                Text(content)
                    .font(.system(size: fontSize))
                    .bold()
                    .frame(width: buttonWidth, height: buttonHeight)
                    .background(buttonColor.mainColor)
                    .cornerRadius(buttonRadius)
                    .foregroundColor(buttonColor.accentColor)
            } else {
                    Image(systemName: content)
                        .font(.system(size: fontSize))
                        .bold()
                        .frame(width: buttonWidth, height: buttonHeight)
                        .background(buttonColor.mainColor)
                        .cornerRadius(buttonRadius)
                        .foregroundColor(buttonColor.accentColor)
            }
        })
    }
    
    /// Used to check if the string passed is a calculator button text or should be converted to systemImage
    /// - Parameter num: the string to check
    /// - Returns: true or false
    func hasNum(num: String) -> Bool {
        let numbers:[String] = ["1","2","3","4","5","6","7","8","9","0", "C", "Avg", "%"]
        
        for c in numbers {
            if num.contains(c) {
                return true
            }
        }
        return false
    }
}
