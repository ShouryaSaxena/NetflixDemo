//
//  ProfilePosts.swift
//  netflixDemo
//
//  Created by Shourya Saxena on 03/02/26.
//


import SwiftUI

struct ProfileView: View {

    // Your 10 posts: "1"..."10"
    let posts = (1...10).map { "\($0)" }

    // Instagram uses 3 equal columns with very small spacing
    let columns = [
        GridItem(.flexible(), spacing: 1),
        GridItem(.flexible(), spacing: 1),
        GridItem(.flexible(), spacing: 1)
    ]

    var body: some View {
        ScrollView {

            VStack(spacing: 12) {

                // MARK: - Profile Header (Image + Stats)
                HStack(alignment: .center) {

                    // Profile Picture
                    Circle()
                        .fill(Color.gray.opacity(0.3))
                        .frame(width: 86, height: 86)

                    Spacer()

//                    ProfileStat(count: "10", title: "Posts")
//                    ProfileStat(count: "1.2K", title: "Followers")
//                    ProfileStat(count: "320", title: "Following")
                }
                .padding(.horizontal)

                // MARK: - Bio Section
                VStack(alignment: .leading, spacing: 4) {
                    Text("Shourya Saxena")
                        .font(.headline)

                    Text("iOS Developer • SwiftUI")
                        .font(.subheadline)

                    Text("Building Instagram UI clones 🚀")
                        .font(.subheadline)
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(.horizontal)

                // MARK: - Edit Profile Button
                Text("Edit Profile")
                    .font(.subheadline.weight(.semibold))
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 6)
                    .overlay(
                        RoundedRectangle(cornerRadius: 6)
                            .stroke(Color.gray.opacity(0.4))
                    )
                    .padding(.horizontal)

                // MARK: - Grid / Reels / Tagged Icons
                HStack {
                    Spacer()
                    Image(systemName: "square.grid.3x3")
                        .font(.title3)
                    Spacer()
                    Image(systemName: "play.rectangle")
                        .font(.title3)
                        .foregroundColor(.gray)
                    Spacer()
                    Image(systemName: "person.crop.square")
                        .font(.title3)
                        .foregroundColor(.gray)
                    Spacer()
                }
                .padding(.vertical, 8)

//                Divider()

                // MARK: - POSTS GRID (Instagram Core)
                LazyVGrid(columns: columns, spacing: 1) {
                    ForEach(posts, id: \.self) { post in
                        Image(post)
                            .resizable()
                            .scaledToFill()
                            .frame(height: 200)
                            .clipped()
                    }
                }
            }
            .padding(.top)
        }
    }
}

#Preview {
    ProfileView()
}
