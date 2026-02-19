//
//  ContentView.swift
//  netflixDemo
//
//  Created by SKLZTECT on 30/01/26.
//

import SwiftUI


//
//var PostList = ["1","2","3","4","5","6","7","8","9","10"]

//var categoryList = ["Action & Thriller","Horror","Comedy","Drama","Romance"]

struct ContentView2: View {
    @StateObject private var auth = AuthViewModel()

    var body: some View {
        Group {
            if auth.isAuthenticated {
                TabView {
                    NavigationStack {
                        HomePageView()
                            .toolbar {
                                ToolbarItem(placement: .topBarTrailing) {
                                    Button("Logout") { auth.logout() }
                                }
                            }
                    }
                    .tabItem {
                        Image(systemName: "house")
                        Text("Home")
                    }
                }
                .tint(.black)
                .ignoresSafeArea()
            } else {
                AuthView(auth: auth)
            }
        }
    }
}


struct HomePageView: View {
    @StateObject private var viewModel = ExploreViewModel()
    
    var body: some View {
        VStack(spacing: 0) {

            Rectangle()
                .fill(Color.white)
                .frame(height: 60)

            TopSection
            StorySection

            FeedSection(viewModel: viewModel)   // List lives here
        }
        .ignoresSafeArea()
    }
}


// UI for The Top 3 icons of the Home Page.
//------------------------------------------------------------

var TopSection: some View {
    HStack(alignment: .center) {
        Image(systemName: "camera")
            .resizable()
            .frame(width: 30, height: 27)
            
        Spacer()
        Image(systemName: "heart")
            .resizable()
            .frame(width: 30, height: 27)
        Image(systemName: "paperplane")
            .resizable()
            .frame(width: 30, height: 27)
        
    }
    .padding(.horizontal)
}


// UI for Stories Section of the Home Page.
//------------------------------------------------------------

var StorySection: some View {
    ScrollView(.horizontal){
        HStack{
            ForEach(0..<50) { index in
                Circle()
                    .frame(width: 80, height: 80)
                    .scaleEffect(1)
            }
        }
        
    }
    .scrollIndicators(.hidden)
    .padding(EdgeInsets(top: 0, leading: 15, bottom: 0, trailing: 0))
}

// UI for Feeds Section of the Home Page.
//------------------------------------------------------------

//var FeedSection: some View {
//    List {
//        ForEach(PostList, id: \.self) { index in
//            VStack(alignment: .leading, spacing: 10) {
//
//                // POST HEADER
//                HStack {
//                    ProfilePicture
//                    VStack(alignment: .leading, spacing: -2) {
//                        Text("Shourya Saxena")
//                            .font(.headline)
//                            .padding(3)
//
//                        Text("\(Image(systemName: "music.note")) Boulevards of Broken Dreams")
//                            .font(.subheadline)
//                            .foregroundColor(.black.opacity(0.6))
//                    }
//                    Spacer()
//                    Image(systemName: "ellipsis")
//                }
//                .padding(.horizontal)
//
//                // POST IMAGE (navigation stays intact)
//                NavigationLink {
//                    PostDetailView(imageName: index)
//                } label: {
//                    Image("\(index)")
//                        .resizable()
//                        .scaledToFill()
//                        .frame(height: 500)
//                        .clipped()
//                }
//                .buttonStyle(.plain)
//
//                // POST ACTIONS
//                HStack(spacing: 10) {
//                    ReactionView(icon: "heart")
//                    ReactionView(icon: "message")
//                    ReactionView(icon: "paperplane")
//
//                    Spacer()
//
//                    Image(systemName: "bookmark")
//                        .resizable()
//                        .frame(width: 17, height: 20)
//                }
//                .padding(.horizontal)
//
//                HStack {
//                    Spacer()
//                    Text("View all comments")
//                        .font(.caption)
//                        .foregroundColor(.gray)
//                    Spacer()
//                }
//            }
//            .listRowInsets(EdgeInsets())       // full width
//            .listRowSeparator(.hidden)         // no dividers
//        }
//    }
//    .listStyle(.plain)
//    .padding(EdgeInsets(top: 20, leading: 0, bottom: 10, trailing: 0))
//}


struct FeedSection: View {

    @ObservedObject var viewModel: ExploreViewModel

    var body: some View {
        ScrollView {
            LazyVStack(spacing: 0) {
                ForEach(viewModel.posts) { post in

                    VStack(alignment: .leading, spacing: 10) {

                        // HEADER
                        HStack {
                            ProfilePicture
                            VStack(alignment: .leading, spacing: -2) {
                                Text("Shourya Saxena")
                                    .font(.headline)
                                Text("\(Image(systemName: "music.note")) Boulevards of Broken Dreams")
                                    .font(.subheadline)
                                    .foregroundColor(.black.opacity(0.6))
                            }
                            Spacer()
                            Image(systemName: "ellipsis")
                        }
                        .padding(.horizontal)

                        // ONLY IMAGE NAVIGATES
                        NavigationLink {
                            PostDetailView(post: post, viewModel: viewModel)
                        } label: {
                            Image(post.imageName)
                                .resizable()
                                .scaledToFill()
                                .frame(height: 500)
                                .clipped()
                                .contentShape(Rectangle())
                        }
                        .buttonStyle(.plain)

                        // ACTION BAR (no accidental navigation)
                        HStack(spacing: 10) {

                            Button {
                                viewModel.toggleLike(for: post.id)
                            } label: {
                                Image(systemName: post.isLiked ? "heart.fill" : "heart")
                                    .foregroundColor(post.isLiked ? .red : .primary)
                            }

                            Image(systemName: "message")
                            Image(systemName: "paperplane")

                            Spacer()

                            Image(systemName: "bookmark")
                        }
                        .padding(.horizontal)
                    }
                    .padding(.bottom, 15)
                }
            }
        }
    }
}





var ProfilePicture: some View {
    Circle()
        .frame(width: 35, height: 35)
        .overlay(
            RoundedRectangle(cornerRadius: 20)
                .inset(by: -4)
                .stroke(.orange, lineWidth: 3))
    
}


    

#Preview {
    ContentView2()
}

