//
//  HomeView.swift
//  SwiftUIDemo
//
//  Created by dohung on 25/2/26.
//

import SwiftUI

struct HomeView: View {
    var body: some View{
        VStack{
            Text("All About")
                .font(.largeTitle)
                .fontWeight(.bold)
                .padding()
            
            Image(information.image)
                .resizable()
                .aspectRatio(contentMode: .fit)
                .cornerRadius(10)
                .padding(40)
            
            Text(information.name)
                .font(.title)
                .padding()
            
        }
    }
}


struct HomeView_Previews: PreviewProvider {
    static var previews: some View {
        HomeView()
    }
}
