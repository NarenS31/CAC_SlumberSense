//
//  AboutView.swift
//  SlumberSense
//
//  Created by naren sara on 6/08/25.
//

import SwiftUI

struct AboutView: View {
    var body: some View {
        NavigationStack {
            HStack{
                Text("Welcome, User!")
                    . font(. system(size: 25))
                    .bold()
            }
            VStack{
                Text("Welcome to SlumberSense, Your Sleep App for how to imporove sleep.").padding()
                Text("About 1 in 3 adults in the United States reported not getting enough rest or sleep every day").padding()
                Text("Estimated 50 to 70 million Americans have chronic, or ongoing, sleep disorders").padding()
                Text("Click the buttons below in order to acces different parts of your app!").padding()
                    Spacer()
                }
                .padding()
        }
        
    }
}

#Preview {
    AboutView()
}
//
//  AboutView.swift
//  test
//
//  Created by naren sara on 10/28/25.
//

