//
//  ContentView2.swift
//  instagram
//
//  Created by iMac02 on 03/02/26.
//
import SwiftUI
struct ContentView4: View {
    
    var body: some View {
      
    List{
            ForEach(0..<5, id: \.self){i in
                ZStack{
                    Image("3")
                        .resizable()
                    
                        .scaledToFit()
                        .frame(width: .infinity, height: .infinity)
                        .frame(minHeight: 850)
                        .frame(maxHeight: 1175)
                        .clipped()
                    VStack(alignment: .trailing){
                        Spacer()
                        HStack{
                            Spacer()
                            VStack{
                                Image(systemName: "heart")
                                    .resizable()
                                    .frame(width: 30, height: 30)
                                    .foregroundColor(Color.white)
                                Text("Like")
                                    .font(.caption)
                                    .foregroundStyle(Color.white)
                                
                                Image(systemName: "message")
                                    .resizable()
                                    .frame(width: 30, height: 30)
                                    .foregroundColor(Color.white)
                                    .scaleEffect(x: -1, y: 1)
                                Text("Comment")
                                    .font(.caption)
                                    .foregroundStyle(Color.white)
                                
                                Image(systemName: "repeat")
                                    .resizable()
                                    .frame(width: 30, height: 30)
                                    .foregroundColor(Color.white)
                                Text("Mix")
                                    .font(.caption)
                                    .foregroundStyle(Color.white)
                                
                                Image(systemName: "paperplane")
                                    .resizable()
                                    .frame(width: 30, height: 30)
                                    .foregroundColor(Color.white)
                                Text("Share")
                                    .font(.caption)
                                    .foregroundStyle(Color.white)
                                
                                Image(systemName: "ellipsis")
                                    .resizable()
                                    .frame(width: 30, height: 10)
                                    .foregroundColor(Color.white)
                                Text("More")
                                    .font(.caption)
                                    .foregroundStyle(Color.white)
                                
                                Image("4")
                                    .resizable()
                                    .frame(width: 30, height: 30)
                                    .overlay(
                                        RoundedRectangle(cornerRadius: 1)
                                            .stroke(Color.white, lineWidth: 1)
                                    )
                                    .padding()
                            }
                        }
                        
                    }
                }
                  
            }
            .background(Color.black)
            .listRowSeparator(.hidden)
            .listRowInsets(EdgeInsets(top: 0, leading: 0, bottom: 0, trailing: 0))
//            .listRowSpacing(-50)
        }
        .ignoresSafeArea()
        .listStyle(.plain)
    }
    
}
#Preview {
    ContentView4()
}
