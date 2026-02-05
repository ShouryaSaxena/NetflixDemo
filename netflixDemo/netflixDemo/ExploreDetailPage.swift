//
//  ExploreDetailPage.swift
//  netflixDemo
//
//  Created by Shourya Saxena on 05/02/26.
//

import SwiftUI

struct ExploreDetailView: View {

    let imageName: String
    @State private var isLiked = false

    var body: some View {
        VStack {

            Image(imageName)
                .resizable()
                .scaledToFit()

            // MARK: - Action Bar
            HStack(spacing: 20) {

                Button {
                    isLiked.toggle()
                } label: {
                    Image(systemName: isLiked ? "heart.fill" : "heart")
                        .foregroundColor(isLiked ? .red : .primary)
                        .font(.title2)
                }

                Button { } label: {
                    Image(systemName: "message")
                        .font(.title2)
                }

                Button { } label: {
                    Image(systemName: "paperplane")
                        .font(.title2)
                }

                Spacer()
            }
            .padding()
        }
        // ✅ Hide ONLY navigation bar (tab bar stays)
        .toolbar(.hidden, for: .navigationBar)
    }
}

#Preview {
    ExploreDetailView(imageName: "1")
}
