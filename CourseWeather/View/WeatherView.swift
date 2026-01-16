//
//  WeatherView.swift
//  CourseWeather
//
//  Created by Arturo Martinez on 1/16/26.
//

import SwiftUI

struct WeatherView: View {
    var weather:WeatherModel
    
    var formattedDate: Date? {
          let df = DateFormatter()
          df.locale = Locale(identifier: "en_US_POSIX")
          df.dateFormat = "yyyy-MM-dd'T'HH:mm"   // matches Open-Meteo
          return df.date(from: weather.current.time)
      }
    
    
    var body: some View {
        ZStack{
            VStack(alignment: .leading){
             
                
                Text("Today's Weather")
                    .font(.system(size: 45))
                    .bold()
                
                if let date = formattedDate {
                    Text(date.formatted(date: .abbreviated, time: .shortened))
                        .font(.title2)
                        .bold()
                }
                else{
                    Text(weather.current.time)
                        .font(.title3)
                }
                
                
                Spacer()
                HStack{
                    if weather.current.is_day == 0 {
                        VStack{
                            Image(systemName: "moon.stars.fill")
                                .resizable()
                                .frame(width: 250, height: 250)
                                .padding(.vertical,50)
                            Text("Night Time").font(.title3).bold()
                        }
                     

                    }else{
                        VStack{
                            Image(systemName: "sun.dust.fill")
                                .resizable()
                                .frame(width: 250, height: 250)
                                .padding(.vertical,50)
                            Text("Day Time").font(.title3)

                        }
                    }
                }.frame(maxWidth:.infinity)
               
                
                
                Spacer()
                
                VStack{
                    HStack(alignment: .center){
                        Text("\(weather.current.temperature_2m,specifier: "%.1f")")
                            .font(.system(size: 90))
                        Text("°C").font(.system(size: 50))
                    }
                    Text("Current wind speed   \(weather.current.wind_speed_10m,specifier: "%.1f") m/s")
                   
                    
                  
                    
                }.frame(maxWidth:.infinity,alignment: .center)
                  
    

            }
            .frame(maxWidth:.infinity,alignment: .leading)
            .padding()
            
                
            
            
        }.frame(maxWidth: .infinity,maxHeight: .infinity)
            .background(Color(#colorLiteral(red: 0, green: 0.1484072208, blue: 0.5822190642, alpha: 1)))
            .preferredColorScheme(.dark)
    }
}


#Preview{
    WeatherView(weather:previewDummyData)
}
