//
//  SongListView.swift
//  preDec10
//
//  Created by Tarun Upadhyay on 10/12/26.
//

import SwiftUI

struct SongListView: View {
  @StateObject var vmObj:VM
    var body: some View {
        ZStack(){
            appBackground()
            List(vmObj.songArr){ item in
                SongView(obj: item, vmObj: vmObj)
                    .cornerRadius(7)
                    .listRowBackground(Color.clear)
                    .listRowSeparator(.hidden)
            }
            .task {
                vmObj.getSongData()
            }
            .scrollContentBackground(.hidden)
        }
    }
}

#Preview {
    SongListView(vmObj: VM())
}
