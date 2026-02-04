//
//  Grids.swift
//  netflixDemo
//
//  Created by SKLZTECT on 04/02/26.
//

import SwiftUI
let movies = ["1","2","3","4","5","6","7","8","9","10","11","12"]
var column1 = [
    GridItem(.adaptive(minimum: 150), spacing: 1),
    
]
struct PhotoGridView: View {
    
    var body: some View {
        ScrollView{
            LazyVGrid(columns: column1, alignment: .leading, spacing: 1) {
                ForEach(movies, id: \.self) { item in
                    Image("\(item)")
                        .resizable()
                        .scaledToFill()
//                        .frame(height: 200)
//                    Text("\(item)")
//                            .font(.caption)
                
                }
            }
        }
    }
}


#Preview {
    PhotoGridView()
}

