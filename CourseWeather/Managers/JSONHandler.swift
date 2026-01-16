//
//  JSONHandler.swift
//  CourseWeather
//
//  Created by Arturo Martinez on 1/16/26.
//

import Foundation

// this is just to preview the dummy data
var previewDummyData:WeatherModel = load("dummyData.json")


func load<T:Decodable>(_ filename:String)->T{
    
    let data:Data
    
    guard let file = Bundle.main.url(forResource: filename, withExtension: nil)
    else{
        fatalError("Fatal error, Couldnt find \(filename) in main bundle")
    }
    
    do{
        data = try Data(contentsOf: file)
    }catch{
        fatalError("Couldnt find file \(filename) from bundle \(error)")
    }
    
    do{
        let decoder = JSONDecoder()
        return try decoder.decode(T.self, from:data )
        
    }catch{
        fatalError("Couldnt parse file \(filename) as \(T.self) \n \(error)")
    }
            
    
}
