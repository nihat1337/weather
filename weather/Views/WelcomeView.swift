//
//  WelcomeView.swift
//  weather
//
//  Created by Nihat Samadov on 13.11.25.
//

import SwiftUI
import CoreLocationUI

struct WelcomeView: View {
    @EnvironmentObject var locationManager: LocationManager
    
    var body: some View {
        VStack{
            VStack(spacing: 20){
                Text("Welcome to the weather app")
                    .bold().font(.title)
                
                Text("Please share your current loaction to get the weather in your area")
                    .padding()
                
            }.multilineTextAlignment(.center)
             .padding()
            
            LocationButton(.shareCurrentLocation){
                locationManager.requestLocation()
            }
            .cornerRadius(38)
            .symbolVariant(.fill)
            .foregroundColor(.white)
            
            
        }
        .frame(maxWidth: .infinity ,maxHeight: .infinity)
    }
}

#Preview {
    WelcomeView()
}
