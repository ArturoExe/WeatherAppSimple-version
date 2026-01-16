//
//  WeatherManager.swift
//  CourseWeather
//
//  Created by Arturo Martinez on 1/16/26.
//


import CoreLocation
import Foundation

class WeatherManager{
    
    func getCurrentWeather(latitude:CLLocationDegrees,longitude:CLLocationDegrees)async throws -> WeatherModel{
        
        guard var urlComponents = URLComponents(string: "https://api.open-meteo.com/v1/forecast") else    {
            fatalError("Wrong Key")
        }

              
                //ADD PARAMETERS TO OUR URL
            urlComponents.queryItems = [
                   URLQueryItem(name: "latitude", value: "\(latitude)"),
                   URLQueryItem(name: "longitude", value: "\(longitude)"),
                   URLQueryItem(name: "current", value: "temperature_2m,is_day,rain,wind_speed_10m,wind_direction_10m"),

               ]
                
                // Access the completed URL with Params
                let url: URL? = urlComponents.url
                
                let request = URLRequest(url:url!)
                
                
                let (data , response) = try await URLSession.shared.data(for: request )
                
                guard (response as? HTTPURLResponse)?.statusCode == 200
                    else{
                            print(response)
                            fatalError("Error fetching data")
                    
                        }
        
        
                print(String(data: data, encoding: .utf8) ?? "No error body")

                let decodedData = try JSONDecoder().decode(WeatherModel.self, from: data)
        
             

                return decodedData
        
        
        
        
    }
    
}
