//
//  TopicList.swift
//  SwiftUIDemo
//
//  👉 Thêm topic mới vào đây
//

import SwiftUI

let topics: [(title: String, subtitle: String, destination: AnyView)] = [
    (
        title: "01 · @State",
        subtitle: "Quản lý trạng thái cục bộ",
        destination: AnyView(StateView())
    ),
    (
        title: "02 · @Binding",
        subtitle: "Truyền dữ liệu hai chiều cha ↔ con",
        destination: AnyView(ParentView())
    ),
    (
        title: "03 · 03_About Me App",
        subtitle: "Display data from a central source in multiple views",
        destination: AnyView(AboutMeApp())
    )
    // Thêm topic mới theo mẫu bên trên
]
