//
//  songModel.swift
//  preDec10
//
//  Created by Tarun Upadhyay on 11/12/26.
//

class songModel:Identifiable,Codable {
    let id:Int
    let songName:String
    let songDescription:String
    let image:String
    var isFavourite:Bool = false
    
    init(id: Int, songName: String, songDescription: String, image: String, isFavourite: Bool) {
        self.id = id
        self.songName = songName
        self.songDescription = songDescription
        self.image = image
        self.isFavourite = isFavourite
    }
}
