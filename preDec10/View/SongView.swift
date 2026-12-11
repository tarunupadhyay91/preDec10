//
//  SongView.swift
//  preDec10
//
//  Created by Tarun Upadhyay on 10/12/26.
//

import SwiftUI

struct SongView: View {
    var body: some View {
        HStack(spacing: 50) {
            AsyncImage(url: URL(string: "https://picsum.photos/seed/1/600")) { image in
                image
                .image?.resizable()
                .scaledToFill()
            
            }
            .frame(width: 40,height: 40)
            .cornerRadius(7)
            
            VStack(spacing: 10) {
                
                Text("Song Name ")
                    .font(.system(size: 20))
                    .bold()
                
                Text("description")
                    .font(.system(size: 15))
            }
            
          
            Button {
                
            } label: {
                Image(systemName: "heart")
                    
            }

                
        }
        .frame(maxWidth: .infinity)
        .padding()
    }
}

#Preview {
    SongView()
}
