//
//  PostDetailView.swift
//  netflixDemo
//
//  Created by Shourya Saxena on 03/02/26.
//
import SwiftUI

struct PostDetailView: View {

    let imageName: String

    var body: some View {
        VStack {
            Image(imageName)
                .resizable()
                .scaledToFit()

            Spacer()
        }
        .navigationTitle("")
        .navigationBarTitleDisplayMode(.inline)
//        .toolbar(.hidden, for: .navigationBar)


    }
}

