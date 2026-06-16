//
//  MarkulatorApp.swift
//  Markulator
//
//  Created by Ruben Stalin on 23/10/2022.
//

import SwiftUI

@main
struct MarkulatorApp: App {
    
    @StateObject var settingsInfo:DefaultsClass = DefaultsClass()
    
    var body: some Scene {
        WindowGroup {
            NavigationView {
                ContentView()
            }
            .preferredColorScheme(settingsInfo.darkMode ? .dark : .light) // applies dark/light mode to the entire app
            .environmentObject(settingsInfo)
            
        }
    }
}
