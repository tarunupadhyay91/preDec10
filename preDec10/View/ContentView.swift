//
//  ContentView.swift
//  preDec10
//
//  Created by Tarun Upadhyay on 10/12/26.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        TabView{
            Tab("Songs List", systemImage:  "house") {
                SongListView()
            }
            Tab("Songs List", systemImage:  "house") {
                SongListView()
            }
            Tab("Songs List", systemImage:  "house") {
                SongListView()
            }
            Tab("Settings", systemImage:  "gear") {
                SongListView()
            }
            
        }
    }
}

#Preview {
    ContentView()
}
