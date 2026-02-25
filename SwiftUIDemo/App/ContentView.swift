//
//  ContentView.swift
//  SwiftUIDemo
//
//  Menu chính (danh sách topic xem ở TopicList.swift)
//

import SwiftUI

// MARK: - ContentView
struct ContentView: View {
    var body: some View {
        NavigationStack {
            List(topics, id: \.title) { topic in
                NavigationLink(destination: topic.destination) {
                    VStack(alignment: .leading, spacing: 4) {
                        Text(topic.title)
                            .font(.headline)
                        Text(topic.subtitle)
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                    }
                    .padding(.vertical, 4)
                }
            }
            .navigationTitle("SwiftUI Demo")
        }
    }
}

#Preview {
    ContentView()
}
