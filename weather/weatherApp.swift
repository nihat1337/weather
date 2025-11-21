//
//  weatherApp.swift
//  weather
//
//  Created by Nihat Samadov on 13.11.25.
//

import SwiftUI

@main
struct weatherApp: App {
    @StateObject private var locationManager = LocationManager()
    
    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(locationManager)
        }
    }
}
