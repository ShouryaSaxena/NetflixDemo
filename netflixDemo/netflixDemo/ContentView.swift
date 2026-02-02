//
//  ContentView.swift
//  netflixDemo
//
//  Created by SKLZTECT on 30/01/26.
//

import SwiftUI

var movieList = ["1","2","3","4","5","6","7","8","9","10"]
var categoryList = ["Action & Thriller","Horror","Comedy","Drama","Romance"]

struct ContentView: View {
    var body: some View {
        TabView{
            VStack {
                HomeHeaderLeft
    //            HomeHeaderRight
                HomeView
                
            }
            .tabItem {
                Image(systemName: "house")
                Text("Home")
                
            }
            .background(Color(.black))
            .ignoresSafeArea()
            
            VStack {
//                HomeHeaderLeft
                HomeHeaderRight
                HomeView
                
            }
            .tabItem {
                Image(systemName: "play")
                Text("Stream")
            }
            .background(Color(.black))
            .ignoresSafeArea()
        }
        .tint(Color.red)
        .background(Color.black)
        
    }
    
}







var HomeHeaderLeft: some View {
    ZStack{
        
        Color.black
            .frame(height: 100)
        Image("LOGO")
            .resizable()
            .scaledToFill()
            .frame(width: 100, height :100)
            .offset(x: -150,y: 20)
        Image(systemName: "person.circle")
            .resizable()
            .foregroundStyle(Color.white)
            .scaledToFit()
            .frame(width: 50, height :50)
            .offset(x: 100,y: 20)
        Image(systemName: "line.horizontal.3")
            .foregroundStyle(Color.white)
            .font(.system(size: 50))
            .offset(x: 160,y: 20)
        
    }
}



var HomeHeaderRight: some View {
    ZStack{
        
        Color.black
            .frame(height: 100)
        Image(systemName: "person.circle")
            .resizable()
            .foregroundStyle(Color.white)
            .scaledToFit()
            .frame(width: 50, height :50)
            .offset(x: 100,y: 20)
        Image(systemName: "line.horizontal.3")
            .foregroundStyle(Color.white)
            .font(.system(size: 50))
            .offset(x: 160,y: 20)
        Image("netflixLogo")
            .resizable()
            .scaledToFill()
            .frame(width: 100, height :100)
            .offset(x: -150,y: 20)
        
        
    }
}




var MovieCards: some View {
    ScrollView(.horizontal, showsIndicators: true){
        HStack{
            ForEach(movieList, id: \.self){ item in
                ZStack{
                    Image(movieList[Int.random(in: 0..<movieList.count)])
                        .resizable()
                        .frame(width: 160, height: 160)
                        .cornerRadius(5)
                        
                    
                    
                    VStack{
                        VStack(alignment: .center) {
//                                                Text("Airpods Pro")
//                                                    .font(Font.title)
//                                                    .foregroundStyle(Color.white)
//                                                    .bold()
//                                                Text("Rs. 1299")
//                                                    .foregroundStyle(Color.white)
//                                                    .bold()
                            Text("Trending")
                                .padding(.horizontal)
                                .background(Color.red)
                                .font(Font.subheadline)
                                .foregroundStyle(Color.white)
                                .offset(x:-37, y: 20)
                            
                        }
                        
                    }
                    
                }
            }
        }
    }
    .padding(.horizontal)
}



var HomeView: some View {
    ScrollView(.vertical, showsIndicators: true){
        
        ForEach(categoryList, id: \.self){ item in
            VStack(alignment: .leading){
                
                Text("\(item)")
                    .foregroundStyle(Color.white)
                    .bold()
                    .font(.system(size: 30))
                    .padding(.horizontal)
                
                MovieCards
                
            }
        }
    }
}

    

#Preview {
    ContentView()
}

