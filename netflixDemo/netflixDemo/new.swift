//
//  new.swift
//  netflixDemo
//
//  Created by SKLZTECT on 03/02/26.
//


import SwiftUI
var movieList1 = ["11","2","3","4","5","6","7","8","9","10"]

struct newView: View {
    @Environment(\.colorScheme) var colorScheme
    var backgroundColor: Color {
        colorScheme == .dark ? Color.black : Color.white
    }

    var body: some View {
        
        NavigationStack{
              VStack{
                  Rectangle()
                    .fill(backgroundColor)
                    .frame(height: 60)
                    .padding(EdgeInsets(top: 0, leading: 0, bottom: 0, trailing: 0))
                  
                  MessageBody()
                  
            }
            .ignoresSafeArea()
        }
        
        
        
    }
    
}
struct SearchBar: View {
    @Environment(\.colorScheme) var colorScheme
    var backgroundColor: Color {
        colorScheme == .dark ? Color.black : Color.white
    }
    var body: some View {
        ZStack{
            Rectangle()
                .fill(backgroundColor == .white ? Color.black.opacity(0.05):Color.white.opacity(1))
                .frame(height: 40)
                .cornerRadius(40)
            HStack{
                Image(systemName: "magnifyingglass")
                    .font(.system(size: 15, weight: .regular, design: .default))
                    .foregroundColor(.black)
                Text("Search or ask Meta AI")
                    .font(.system(size: 15, weight: .regular, design: .default))
                    .foregroundColor(Color.black.opacity(0.6))
                Spacer()
            }
            .padding(EdgeInsets(top: 0, leading: 15, bottom: 0, trailing: 15))
                
        }
        .padding(EdgeInsets(top: 0, leading: 10, bottom: 0, trailing: 10))
    }
}

struct MessagesTopBar: View {
    var body: some View {
        HStack(alignment: .center) {
            
            Spacer()
            HStack{
                Text ("shouryasaxena01")
                    .font(Font.system(size: 18, weight: .bold, design: .default))
                Image(systemName: "chevron.down")
                    .font(Font.system(size: 12, weight: .light, design: .default))
            }
            
            Spacer()
            NavigationLink(destination: ProfilePage()) {
                Image(systemName: "square.and.pencil")
                    .resizable()
                    .frame(width: 25, height: 25)
                    .foregroundColor(Color.black)
            }
            .navigationLinkIndicatorVisibility(.hidden)
            
        }
        .padding(EdgeInsets(top: 0, leading: 10, bottom: 0, trailing: 10))
    }
    
}

struct MessageBody: View {
    var body: some View {
        MessagesTopBar()
        List {
            VStack(spacing: 10){
                
                SearchBar()
                ScrollingMessageBubbles()
                HStack{
                    Text("Messages")
                    Spacer()
                    Text("Requests")
                        .foregroundColor(Color.blue)
                }
                .padding(EdgeInsets(top: 0, leading: 10, bottom: 10, trailing: 10))
                .bold()
                
                ForEach(movieList1, id: \.self) { index in
                    HStack(spacing:20){
                        NavigationLink {
                            ContentView2()
                        } label: {
                            Image("\(index)")
                                .resizable()
                                .scaledToFill()
                                .frame(width: 50, height: 50)
                                .cornerRadius(50)
                        }
                        .navigationLinkIndicatorVisibility(.hidden)
                        Text("\(index)")
                            .font(Font.system(size: 20, weight: .bold, design: .default))
                        Spacer()
                        Image(systemName: "camera")
                            .resizable()
                            .scaledToFill()
                            .frame(width: 20, height: 20)
                            .padding(EdgeInsets(top: 0, leading: 0, bottom: 0, trailing: 20))
                    }
                    
                    .padding(EdgeInsets(top: 0, leading: 10, bottom: 20, trailing: 10))
                }
            }
            .listRowInsets(EdgeInsets())
            .listRowSeparator(.hidden)
        }
        .listStyle(.plain)
        .scrollContentBackground(.hidden)
        .background(Color.white)
        .padding(EdgeInsets(top: 0, leading: 0, bottom: 0, trailing: 0))
    }
}

struct ScrollingMessageBubbles: View {
    @Environment(\.colorScheme) var colorScheme
    var backgroundColor: Color {
        colorScheme == .dark ? Color.black : Color.white
    }
    var body: some View {
        ScrollView(.horizontal, showsIndicators: false){
            HStack{
                ForEach(movieList1, id: \.self) { index in
                    ZStack {
                        Image("profilePic")
                            .resizable()
                            .frame(width: 80, height: 80)
                            .cornerRadius(80)
                            .overlay(RoundedRectangle(cornerRadius: 80).stroke(backgroundColor, lineWidth: 9))
                        
                        if index <= movieList[2] {
                            ZStack {
                                Image(systemName: "bubble.left.fill")
                                    .resizable()
                                
                                    .frame(width: 80, height: 50)
                                    .scaledToFit()
                                    .foregroundColor(Color.white)
                                    .clipped()
                                    .shadow(color: Color.black.opacity(0.3), radius: 5, x: 0, y: 0)
                                Text("Today's vibe...")
                                    .font(.system(size: 12, weight: .light, design: .default))
                                    .foregroundColor(Color.black)
                                    .frame(width: 70)
                                    .offset(x: 0, y: -5)
                                
                            }.offset(x: 0, y: -40)
                        }
                    }
                    
                    .padding(EdgeInsets(top: 0, leading: 10, bottom: 0, trailing: 0))
                }
                
            }
            .frame(minHeight: 150)
        }
        
        .padding(EdgeInsets(top: 10, leading: 10, bottom: 0, trailing: 0))
        
    }
}






#Preview {
    newView()
}












//struct customView: View {
//    var body: some View {
//        NavigationStack{
//            List {
//                NavigationLink {
//                    ContentView2()
//                } label: {
//                    Text("Deepanshu")
//                }
//                Text("Dogesh Gang")
//                Text("Chota Tarun")
//                NavigationLink {
//                ProfilePage()
//                } label: {
//                    Text("Shourya Saxena")
//                }
//            }
//        }
//    }
//}
