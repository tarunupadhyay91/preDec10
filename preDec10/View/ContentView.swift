//
//  ContentView.swift
//  preDec10
//
//  Created by Tarun Upadhyay on 10/12/26.
//

import SwiftUI

struct ContentView: View {
    @StateObject var vmObj = VM()
    @State private var navigationStr = "Home"
    var body: some View {
        NavigationStack(){
            TabView(){
                Tab("Songs List", systemImage:  "house") {
                    SongListView(vmObj: vmObj)
                        .tag(0)
                }
                
                Tab("Favourite", systemImage:  "house") {
                    FavouriteView(vmObj: vmObj)
                        .tag("b")
                }
                Tab("Songs List", systemImage:  "house") {
                    // SongListView()
                }
                Tab("Settings", systemImage:  "gear") {
                    //  SongListView()
                }
                
            }
            .navigationTitle($navigationStr)
        }
    }
}

#Preview {
    ContentView()
}
