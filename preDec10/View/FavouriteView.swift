//
//  FavouriteView.swift
//  preDec10
//
//  Created by Tarun Upadhyay on 11/12/26.
//

import SwiftUI

struct FavouriteView: View {
    @StateObject var vmObj:VM
      var body: some View {
          List(vmObj.favouritesArr){ item in
              SongView(obj: item, vmObj: vmObj)
                  .cornerRadius(7)
          }
          .task {
              vmObj.favouritesSongs()
          }
      }
}

#Preview {
    FavouriteView(vmObj: VM())
}
