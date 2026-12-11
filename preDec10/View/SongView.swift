//
//  SongView.swift
//  preDec10
//
//  Created by Tarun Upadhyay on 10/12/26.
//

import SwiftUI

struct SongView: View {
    var obj:songModel
    @State private var imageString = "heart"
    @StateObject var vmObj:VM
    var body: some View {
        ZStack(){
            Color.gray.opacity(0.7)
                .ignoresSafeArea()
            HStack(spacing: 80 ){
                AsyncImage(url: URL(string: obj.image)) { image in
                    image
                        .image?.resizable()
                        .scaledToFill()
                    
                }
                .frame(width: 40,height: 40)
                .cornerRadius(7)
                
                VStack(spacing: 10) {
                    
                    Text(obj.songName)
                        .font(.system(size: 20))
                        .bold()
                    
                    Text(obj.songDescription)
                        .font(.system(size: 15))
                }
                
               
                Button {
                    obj.isFavourite = obj.isFavourite ? false : true
                    imageString = obj.isFavourite ? "heart.fill" : "heart"
                    vmObj.addtofavourite(item: obj)
                } label: {
                    Image(systemName:  $imageString.wrappedValue )
                    
                }
            }
            .padding()
            
        }
    }
}

#Preview {
    SongView(obj: songModel(id: 1, songName: "Song Name", songDescription: "Song", image: "https://picsum.photos/seed/1/600", isFavourite: false), vmObj: VM())
}
