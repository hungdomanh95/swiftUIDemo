//
//  ContentView.swift
//  SwiftUIDemo
//
//  Created by dohung on 20/1/26.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        Rectangle().fill(.red)
            .frame(width: .infinity, height: .infinity)
            .ignoresSafeArea()
            .overlay {
                RoundedRectangle(cornerSize: CGSize(width: 50, height: 50),
                                 style: .circular).fill(.green)
                    .frame(width: 350,height: 350)
            }
    }
}

#Preview {
    ContentView()
}
