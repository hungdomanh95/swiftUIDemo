//
//  State.swift
//  SwiftUIDemo
//
//  Created by dohung on 10/2/26.
//

import SwiftUI

struct StateView: View {
    // 🔸 Khai báo @State - nguồn dữ liệu cục bộ
    @State private var count: Int = 0
    @State private var message: String = "Chào bạn!"
    @State private var isOn: Bool = false
    
    var body: some View {
        VStack(spacing: 20) {
                    // 🔸 Đọc giá trị State
                    Text("Số đếm: \(count)")
                        .font(.largeTitle)
                    
                    Text(message)
                        .font(.headline)
                        .foregroundColor(isOn ? .green : .red)
                    
                    // 🔸 Thay đổi giá trị State → View tự động cập nhật
                    Button("Tăng") {
                        count += 1  // ← Thay đổi state
                    }
                    
                    Button("Giảm") {
                        count -= 1  // ← Thay đổi state
                    }
                    
                    Button("Đổi tin nhắn") {
                        message = message == "Chào bạn!"
                            ? "Hello World!"
                            : "Chào bạn!"
                    }
                    
                    // 🔸 Toggle cũng dùng @State (qua Binding)
                    Toggle("Bật/Tắt", isOn: $isOn)
                        .padding()
                }
                .padding()

    }
}



#Preview {
    StateView()
}
