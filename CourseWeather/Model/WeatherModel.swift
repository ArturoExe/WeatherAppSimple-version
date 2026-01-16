//
//  WeatherModel.swift
//  CourseWeather
//
//  Created by Arturo Martinez on 1/16/26.
//

import Foundation

class WeatherModel:Codable{
    
    var latitude:Double
    var longitude:Double
    var current: Current

}



class Current:Codable{
    var time: String
    var temperature_2m: Double
    var is_day: Int
    var rain: Int
    var wind_speed_10m: Double
    
    
}
