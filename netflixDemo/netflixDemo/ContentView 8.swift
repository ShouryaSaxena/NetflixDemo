//
//  ContentView.swift
//  okbee
//
//  Created by Mac04 on 27/01/26.
//

import SwiftUI
var movies: [String] = []


struct ProfilePage: View {
    
    @State private var isFollowing: Bool = false
    @State private var followerCount: Int = Int.random(in: 10...1000)
    
    @Environment(\.colorScheme) var colorScheme
    var backgroundColor: Color {
        colorScheme == .dark ? Color.black : Color.white
    }
    
    var body: some View {
        
        VStack {
            Rectangle()
                .fill(Color.white)
                .frame(height: 55)
            ScrollView {
                ProfileTopBar()
                ProfileInfo()
                GridOptions()
                PostGridView()
            }
        }.ignoresSafeArea()
    }
        
}

struct ProfileTopBar: View {
    @Environment(\.colorScheme) var colorScheme
    var backgroundColor: Color {
        colorScheme == .dark ? Color.black : Color.white
    }
    var body: some View {
        HStack(alignment: .center) {
            Image(systemName: "plus")
                .resizable()
                .frame(width: 20, height: 20)
            
            Spacer()
            HStack(spacing: 20) {
                Text ("\(Image(systemName: "lock")) shouryasaxena01  \(Image(systemName: "chevron.down"))")
                    .font(Font.system(size: 15, weight: .bold, design: .default))
                    
                NavigationLink(destination: ProfilePage()) {
                    Image("threadsLogo")
                        .resizable()
                        .frame(width: 40, height: 25)
                        .foregroundColor(Color.black)
                }
                NavigationLink(destination: ProfilePage()) {
                    Image(systemName: "line.horizontal.3")
                        .resizable()
                        .frame(width: 20, height: 15)
                        .foregroundColor(Color.black)
                }
            }
            
            
        }
        .padding(EdgeInsets(top: 0, leading: 10, bottom: 40, trailing: 10))
    }
}


struct ProfileInfo: View {
    var body: some View {
        VStack {
            HStack {
                Spacer()
                ZStack {
                    Image("profilePic")
                        .resizable()
                        .frame(width: 100, height: 100)
                        
                    Image(systemName: "plus.circle.fill")
                        .resizable()
                        .frame(width: 25, height: 25)
                        .background(.white)
                        .cornerRadius(20)
                        .overlay(
                            RoundedRectangle(cornerRadius: 20)
                                .stroke(.white,lineWidth: 2)
                                .opacity(0.7)
                        )
                        .offset(x: 32, y: 32)
                    
                    ZStack {
                        Image(systemName: "bubble.left.fill")
                            .resizable()
                        
                            .frame(width: 80, height: 60)
                            .scaledToFit()
        //                    .background(.white)
                            .foregroundColor(Color.white)
                            .cornerRadius(20)
                            .clipped()
                            .shadow(color: Color.black.opacity(0.3), radius: 5, x: 0, y: 0)
                        Text("Ready for...")
                            .font(.system(size: 12, weight: .medium, design: .default))
                            .foregroundColor(Color.gray)
                            .frame(width: 50)
                            .offset(x: 0, y: -5)
                        
                    }.offset(x: -10, y: -40)
                }
                .padding(EdgeInsets(top: 20, leading: 0, bottom: 0, trailing: 0))
                
                
                VStack(alignment: .leading, spacing: 10) {
                    Spacer()
                    Text("Shourya Saxena")
                        .font(.system(size: 15, weight: .medium, design: .default))
                        .foregroundColor(Color.black)
                    HStack(spacing: 35) {
                        VStack {
                            Text("9")
                            Text("Posts")
                        }
                        .font(.system(size: 15, weight: .medium))
                        VStack {
                            Text("365")
                            Text("Followers")
                        }
                        .font(.system(size: 15, weight: .medium))
                        VStack {
                            Text("1823")
                            Text("Following")
                        }
                        .font(.system(size: 15, weight: .medium))
                    }
                    Spacer()
                }
                Spacer()
            }
            Text("Frequently Inactive 💫 (Coz there's nothing to post here!😪)")
                .font(.system(size: 15, weight: .regular))
                .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .leading)
                .padding(EdgeInsets(top: 10, leading: 20, bottom: 10, trailing: 0))
        }
        
        HStack {
            ZStack {
                Rectangle()
//                    .frame(width: 150, height: 30)
                    .background(Color.blue)
                    .opacity(0.05)
                    .cornerRadius(5)
                Text("Edit profile")
                    .font(.system(size: 13, weight: .medium))
                    .foregroundColor(Color.black)
            }
            ZStack {
                Rectangle()
//                    .frame(width: 150, height: 30)
                    .background(Color.blue)
                    .opacity(0.05)
                    .cornerRadius(5)
                Text("Share Profile")
                    .font(.system(size: 13, weight: .medium))
                    .foregroundColor(Color.black)
            }
            ZStack {
                Rectangle()
                    .frame(width: 30, height: 25)
                    .background(Color.blue)
                    .opacity(0.05)
                    .cornerRadius(5)
                Image(systemName: "person.and.person")
                    .font(.system(size: 15, weight: .regular))
                    
            }
            
            
        }
        .padding(.horizontal)
        
        
    }
}

struct GridOptions: View {
    var body: some View {
        HStack(spacing: 20) {
            Spacer()
            Image(systemName: "square.grid.3x3.fill")
                .resizable()
                .frame(width: 25, height: 25)
            Spacer()
            Image(systemName: "play.rectangle")
                .resizable()
                .frame(width: 25, height: 25)
            Spacer()
            Image(systemName: "repeat")
                .resizable()
                .frame(width: 25, height: 30)
            Spacer()
            Image(systemName: "person.crop.square")
                .resizable()
                .frame(width: 25, height: 25)
            Spacer()
        }
        .padding(.top, 20)
        
    }
}
var column = [
    GridItem(.flexible(minimum: 50,maximum: .infinity), spacing: 2),
    GridItem(.flexible(minimum: 50,maximum: .infinity), spacing: 2),
    GridItem(.flexible(minimum: 50,maximum: .infinity), spacing: 2)
]



struct PostGridView: View {
    var body: some View {
        ScrollView{
            LazyVGrid(columns: column, alignment: .leading, spacing: 2) {
                ForEach(Array(movies.indices.reversed()), id: \.self) { item in
                    Image("\(movies[item])")
                        .resizable()
                        .scaledToFit()
                        .frame(maxHeight: .infinity)
                        .frame(minHeight: 200)
                        .aspectRatio(1/1.5, contentMode: .fill)
                        .clipped()
                        .background(.black)
                }
            }
        }

        .padding(EdgeInsets(top: 0, leading: 2, bottom: 0, trailing: 2))
    }
}



#Preview {
    ProfilePage()
}
