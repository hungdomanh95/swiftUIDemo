//
//  ContentView.swift
//  SwiftUIDemo
//
//  Created by dohung on 20/1/26.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        //        ZStack{
        //            Rectangle().fill(.red)
        //                .frame(width: .infinity, height: CGFloat.infinity)
        //                .ignoresSafeArea()
        //                .overlay {
        //                    RoundedRectangle(cornerSize: CGSize(width: 50, height: 50),
        //                                     style: .circular).fill(.green)
        //                        .frame(width: 350,height: 350)
        //                        .shadow(color:.yellow, radius: 10, x:-10, y:-10)
        //                        .overlay{
        //                            ExtractedView()
        //                        }
        //                }
        //
        //
        //            Rectangle()
        //                .fill(.blue)
        //                .frame(width: 100, height: 100)
        //
        //
        //        }



        //        VStack(alignment: .trailing){
        //            Spacer()
        //            Rectangle().fill(.red).frame(width: 100, height:100).frame(maxWidth: .infinity)
        //            Spacer()
        //            Rectangle().fill(.blue).frame(width: 100, height:100)
        //            Spacer()
        //            Rectangle().fill(.green).frame(width: 100, height:100)
        //            Spacer()
        //        }

        //        HStack(spacing: 0){
        //            Rectangle().fill(.red).layoutPriority(1)
        //            Rectangle().fill(.green).layoutPriority(1)
        //        }



        //        SCROLL VIEW
//        ScrollView {
//            VStack(
//                alignment: .leading,
//                spacing: 10
//            ) {
//                ScrollView(.horizontal){
//                    ScrollView {
//                        HStack(
//                            alignment: .top,
//                            spacing: 10
//                        ) {
//                            ForEach(
//                                1...100,
//                                id: \.self
//                            ) {
//                                Text("Item \($0)")
//                            }
//                        }
//
//                    }
//                }
//            }
//            ForEach(
//                1...10,
//                id: \.self
//            ) {
//                Text("Item \($0)")
//            }
//        }

        VStack{
            ScrollView{
                ForEach(0..<100){idx in
                    Text("Item A \(idx)").onAppear{
                        print("Appear A \(idx)")
                    }.onDisappear(
                        print("Dis A \(idx)")
                    )
                }
            }
        }



    }
}



#Preview {
    ContentView()
}

struct ExtractedView: View {
    var body: some View {
        Circle().fill(.blue)
            .border(.black, width: 5)
            .frame(width: 300, height: 300)

    }
}
