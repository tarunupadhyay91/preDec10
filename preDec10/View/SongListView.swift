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
        List(vmObj.songArr){ item in
            SongView(obj: item, vmObj: vmObj)
                .cornerRadius(7)
        }
        .task {
            vmObj.getSongData()
        }
    }
}

#Preview {
    SongListView(vmObj: VM())
}
