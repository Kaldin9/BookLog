//
//  ContentView.swift
//  BookLog
//
//
//

import SwiftUI

struct ContentView: View {
    @StateObject private var storage = BookStorage()
    
    var body: some View {
        TabView {
            SearchBooksView()
                .environmentObject(storage)
                .tabItem {
                    Image(systemName: "magnifyingglass")
                    Text("Поиск")
                }
                .tag(0)
            
            MyBooksView(storage: storage)
                .tabItem {
                    Image(systemName: "books.vertical")
                    Text("Мои книги")
                }
                .tag(1)
        }
    }
}
