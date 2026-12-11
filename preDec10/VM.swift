//
//  VM.swift
//  preDec10
//
//  Created by Tarun Upadhyay on 11/12/26.
//
import Combine
class VM:ObservableObject {
    @Published var songArr = [songModel]()
    @Published var favouritesArr = [songModel]()
    
    func getSongData(){
        for i in 0..<10 {
           let songObj = songModel(id: i, songName: "name", songDescription: "sdhgfs", image: "https://picsum.photos/seed/1/600",isFavourite: false)
            songArr.append(songObj)
        }
     }
    
    func favouritesSongs(){
        favouritesArr = songArr.filter{$0.isFavourite == true}
    }
    
    func addtofavourite(item:songModel?){
        favouritesArr.append(item!)
    }
    
    
}
