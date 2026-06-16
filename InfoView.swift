//
//  InfoView.swift
//  Markulator
//
//  Created by Ruben Stalin on 09/11/2022.
//

import SwiftUI

struct InfoView: View {
    
    let url = "https://forms.gle/BTGLESgXHD6e9ZdMA"
    
    var body: some View {
        ScrollView {
            Text("Markulator is an app that has been developed after years of extensive research and development. Our goal is and has always been to help teachers give students marks with ease and this app does exactly that. We hope you're able to save your time through the use of this app")
                .padding()
            
            Text("If you experienced an app crash or have any suggestions for improvements please add them using the below link")
                .padding()

            Text(.init(url))
                .padding()
                .background(Material.regular)
                .cornerRadius(10)
                .textSelection(.enabled)
            
            Text("Warnings:")
                .font(.title)
                .foregroundColor(.red)
                .bold()
                .padding(.top, 30)
                .padding(.bottom, -5)
            Text("Please note that as the app is still in its prototype phase your iPhone may be prone to fatal viruses. There are also chances of your iPhone overheating and exploding or dying unexpectedly. Avoid charging past 35% to stay safe. Thank You for understanding 😄")
                .padding()
            
            Toggle("I agree to the above terms", isOn: .constant(true))
                .padding()
                
        }
        .scrollIndicators(.never)
        .padding()
        .navigationTitle("About")
    }
}

struct InfoView_Previews: PreviewProvider {
    static var previews: some View {
        NavigationView{
            InfoView()
        }
        .preferredColorScheme(.dark)
        
    }
}
