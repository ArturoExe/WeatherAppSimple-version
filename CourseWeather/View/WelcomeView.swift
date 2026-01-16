//
//  WelcomeView.swift
//  CourseWeather
//
//  Created by Arturo Martinez on 1/16/26.
//

 import SwiftUI
import CoreLocationUI
struct WelcomeView:View {
    
    
    @ObservedObject var locationManager: LocationManager

    var body: some View {

        VStack{
            VStack{
                
                Text("Welcome to my weather app")
                    .bold()
                    .font(.title)
                
                
                Text("share location to get the weather")
                    .padding()
            }
            .multilineTextAlignment(.center)
            .padding()
            .padding(.horizontal)
            
            LocationButton(.shareCurrentLocation){
                locationManager.requestLocation()
            }
            .clipShape(RoundedRectangle(cornerRadius: 20))
            .foregroundStyle(.white)
            

        }.frame(maxWidth:.infinity,maxHeight: .infinity,)
    }
}

