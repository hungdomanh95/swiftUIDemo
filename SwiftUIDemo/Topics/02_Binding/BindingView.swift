//
//  Binding.swift
//  SwiftUIDemo
//
//  Created by dohung on 10/2/26.
//


//🔍 Giải thích:
//
//ParentView sở hữu volume qua @State
//VolumeSlider chỉ mượn qua @Binding → thay đổi ở con = thay đổi ở cha
//Dòng dữ liệu: @State (cha) ↔ @Binding (con) = hai chiều

import SwiftUI

struct ParentView: View {
    @State private var volumn: Double = 50
    @State private var isMuted: Bool = false

    
    var body: some View {
        VStack{
           Text("Âm Lượng: \(Int(volumn))%")
            
            VolumeSlider(value:$volumn, isMuted: $isMuted)
            
       
            if(isMuted){
                Text("🔇 Đã tắt tiếng")
            }
            
        }.padding(50)

    }
}


struct VolumeSlider: View {
    @Binding var value: Double
    @Binding var isMuted: Bool
    var body: some View{
        Slider(value: $value, in: 0...100)
        
        Button(isMuted ? "Bỏ tắt tiếng" : "Tắt tiếng") {
            isMuted.toggle()   // Thay đổi propagate lên cha
        }
        
    
    }
}

#Preview {
    ParentView()
}
