//
//  ContentView.swift
//  netflixDemo
//
//  Created by SKLZTECT on 30/01/26.
//

import SwiftUI
//
var PostList = ["1","2","3","4","5","6","7","8","9","10"]
//var categoryList = ["Action & Thriller","Horror","Comedy","Drama","Romance"]

struct ContentView2: View {
    
    @State var isLiked: Bool = false
    @State var likeCount: Int = Int.random(in: 0...10000)
    var body: some View {
        NavigationStack {
            TabView {
                VStack{
                    Rectangle()
                        .fill(Color.white)
                        .frame(height: 60)
                    ScrollView{
                        VStack(spacing: 20){
                            HStack(alignment: .center) {
                                Image(systemName: "plus")
                                    .resizable()
                                    .frame(width: 30, height: 27)
                                Spacer()
                                Text ("Instagram")
                                    .font(Font.system(size: 18, weight: .bold, design: .default))
                                    
                                Spacer()
                                NavigationLink(destination: ProfilePage()) {
                                    Image(systemName: "heart")
                                        .resizable()
                                        .frame(width: 30, height: 27)
                                }
                                
                            }
                            .padding(.horizontal)
                            StorySection
                            FeedSection(
                                isLiked: $isLiked, likeCount: $likeCount
                            )
                        }
                    }
                }.ignoresSafeArea()
                    .tabItem {
                        Image(systemName: "house")
    //                    Text("Home")
                    }
                ProfilePage()
                    .tabItem {
                        Image(systemName: "play.rectangle.fill")
    //                    Text("Profile")
                    }
                ProfilePage()
                    .tabItem {
                        Image(systemName: "paperplane")
    //                    Text("Profile")
                    }
                ProfilePage()
                    .tabItem {
                        Image(systemName: "magnifyingglass")
    //                    Text("Profile")
                    }
                ProfilePage()
                    .tabItem {
                        Image(systemName: "person.fill")
    //                    Text("Profile")
                    }
                
            
            }
            
            .tint(.black)
            .clipped()
            .ignoresSafeArea()
            
        }
        .navigationTitle("Navigation")
    }
}

// UI for The Top 3 icons of the Home Page.
//------------------------------------------------------------



// UI for Stories Section of the Home Page.
//------------------------------------------------------------

var StorySection: some View {
    ScrollView(.horizontal){
        HStack{
            ForEach(0..<50) { index in
                VStack{
                    Circle()
                        .frame(width: 80, height: 80)
                        .scaleEffect(1)
                    Text("shourya")
                        .font(Font.system(size: 12, weight: .bold, design: .default))
                }
            }
        }
        
    }
    .scrollIndicators(.hidden)
    .padding(EdgeInsets(top: 0, leading: 15, bottom: 0, trailing: 0))
}

// UI for Feeds Section of the Home Page.
//------------------------------------------------------------

struct FeedSection: View {
//    
    @Binding var isLiked: Bool
    @Binding var likeCount: Int
    
    var body: some View {
        VStack(spacing: 10){
            ForEach(PostList, id: \.self) { index in
                VStack(alignment: .leading, spacing: 5){
                    
            //        POST HEADER
                    HStack{
                        ProfilePicture
                        VStack(alignment: .leading, spacing: -2){
                            Text("Shourya Saxena")
                                .font(.headline)
                                .padding(3)
                            Text("\(Image(systemName: "music.note")) Boulevards of Broken Dreams")
                                .font(.subheadline)
                                .foregroundColor(Color.black.opacity(0.6))
                            
                        }
                        Spacer()
                        Image(systemName: "ellipsis")
                            .frame(width: 15, height: 15)
                            .foregroundColor(Color.black)
     
                    }
                    .padding(20)
                    
                    //        POST IMAGE
                    ZStack {
                        Image("\(index)")
                            .resizable()
                            .scaledToFill()
                            .frame(height: 500)
                            .clipped()
                        ZStack{
                            Circle()
                                .frame(width: 25, height: 25)
                                .foregroundColor(Color.black.opacity(0.5))
                            Image(systemName: "speaker.wave.3.fill")
                                .resizable()
                                .frame(width: 12, height: 10)
                                .foregroundColor(Color.white)
                                
                        }.offset(x: 140, y: 220)
                            
                    }

                    
                    VStack(alignment: .center, spacing: 0){
                        
        //           Post's Reaction counts and Bookmarks Section
                        
                        HStack(spacing: 10){
                            HStack (spacing: 5){
                                Button {
                                    isLiked.toggle()
                                    likeCount += isLiked ? 1 : -1
                                } label: {
                                    Image(systemName: isLiked ? "heart.fill" : "heart")
                                     .resizable()
                                     .frame(width: 20, height: 20)
                                     .foregroundColor( isLiked ? .red : .black)
                                }
                                
                                Text("\(likeCount)").font(Font.system(size: 12, weight: .semibold))
                            }
                            HStack (spacing: 5){
                                Image(systemName: "bubble.right")
                                    .resizable()
                                    .frame(width: 20, height: 20)
                                Text("\(Int.random(in: 0...10000))").font(Font.system(size: 12, weight: .semibold))
                            }
                            HStack (spacing: 5){
                                Image(systemName: "paperplane")
                                    .resizable()
                                    .frame(width: 20, height: 20)
                                Text("\(Int.random(in: 0...10000))").font(Font.system(size: 12, weight: .semibold))
                            }
                            
                            Spacer()
                            
                            Image(systemName: "bookmark")
                                .resizable()
                                .frame(width: 17, height: 20)
                                .padding(EdgeInsets(top: 0, leading: 0, bottom: 0, trailing: 25))
                            
                        }
                        .padding(EdgeInsets(top: 10, leading: 25, bottom: 0, trailing: 0))
                        
                        HStack{
                            Spacer()
                            Text("View all \(Int.random(in: 0...10000)) comments").font(Font.system(size: 12, weight: .semibold))
                                .foregroundColor(.gray)
                            Spacer()
                        }
                        
         //              Caption & Hashtags Section
                        
                        
                        
                    }
                    
                    
                }
            }
        }
        .shadow(color:Color.gray, radius: 5)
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
