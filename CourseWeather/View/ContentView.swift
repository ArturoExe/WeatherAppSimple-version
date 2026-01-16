//
//  ContentView.swift
//  CourseWeather
//
//  Created by Arturo Martinez on 1/16/26.
//

import SwiftUI
import Foundation
struct ContentView: View {
    
    @StateObject var locationManager:LocationManager = LocationManager()
    var weatherManager:WeatherManager = WeatherManager()
    @State var weather : WeatherModel?
    
    var body: some View {
        
        VStack {
            
            if let location = locationManager.location{
                if let weather = weather {
                    WeatherView(weather: weather)
                }else{
                    LoadingView()
                        .task {
                            do{
                                weather = try await weatherManager.getCurrentWeather(latitude: location.latitude, longitude: location.longitude)
                            }catch{
                                print("Error:\(error)")
                            }
                        }
                }
                
                
            }else {
                if locationManager.isLoading{
                    LoadingView()
                    
                }else{
                    WelcomeView(locationManager: locationManager)
                       

                }
            }
            
        }
        .background(Color(#colorLiteral(red: 0, green: 0.1484072208, blue: 0.5822190642, alpha: 1)))
        .foregroundStyle(.white)
        
        
      
    }
    

}


#Preview {
    ContentView()
}
