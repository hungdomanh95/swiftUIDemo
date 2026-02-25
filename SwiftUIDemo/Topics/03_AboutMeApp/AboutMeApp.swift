//
//  Aboutme.swift
//  SwiftUIDemo
//
//  Created by dohung on 25/2/26.
//

import SwiftUI

struct AboutMeApp: View {
    var body: some View{
        TabView{
            HomeView()
                .tabItem {
                    Label("Home", systemImage: "person")
                }
            
            StoryView()
                .tabItem {
                    Label("Story", systemImage: "book")
                }
            
            FavoritesView()
                .padding()
                .tabItem {
                    Label("Favorites", systemImage: "star")
                }
            
            FunFactsView()
                .tabItem {
                    Label("Fun Facts", systemImage: "hand.thumbsup")
                }
        }
    }
}



struct AboutMeApp_Previews: PreviewProvider {
    static var previews: some View {
        AboutMeApp()
    }
}
