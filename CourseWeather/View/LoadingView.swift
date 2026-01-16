//
//  LoadingView.swift
//  CourseWeather
//
//  Created by Arturo Martinez on 1/16/26.
//

import SwiftUI

struct LoadingView:View {
    var body: some View {
        
        ProgressView().progressViewStyle(CircularProgressViewStyle(tint: .blue))
            .frame(maxWidth: .infinity,maxHeight: .infinity)
        
    }
}

#Preview {
    LoadingView()
}
