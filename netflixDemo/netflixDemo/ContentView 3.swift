//
//  ContentView.swift
//  netflixDemo
//
//  Created by SKLZTECT on 30/01/26.
//

import SwiftUI

var users: [String] = ["Tarun","Kaptan","Deepanshu","Tarun","Divyansh","Tarun","Kaptan","Deepanshu","Tarun","Divyansh","Tarun","Kaptan","Deepanshu","Tarun","Divyansh"]

struct ChatsPage: View {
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





    

#Preview {
    ChatsPage()
}

