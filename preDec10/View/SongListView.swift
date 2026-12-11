//
//  SongListView.swift
//  preDec10
//
//  Created by Tarun Upadhyay on 10/12/26.
//

import SwiftUI

struct SongListView: View {
    var body: some View {
        List(0..<20){ item in
            SongView()
        }
    }
}

#Preview {
    SongListView()
}
