//
//  explorePage.swift
//  netflixDemo
//
//  Created by Shourya Saxena on 05/02/26.
//

import SwiftUI

struct ExploreView: View {

//    let posts = (1...10).map { "\($0)" }

    let columns = [
        GridItem(.flexible(minimum: 50, maximum: 150), spacing: 1),
        GridItem(.flexible(minimum: 50, maximum: 150), spacing: 1),
        GridItem(.flexible(minimum: 50, maximum: 150), spacing: 1)
    ]

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 20) {

                    // SEARCH BAR
                    HStack(spacing: 8) {
                        Image(systemName: "magnifyingglass")
                            .foregroundColor(.gray)
                        Text("Search")
                            .foregroundColor(.gray)
                        Spacer()
                    }
                    .padding(10)
                    .background(Color(.systemGray5))
                    .cornerRadius(10)
                    .padding(.horizontal)

                    // GRID
                    LazyVGrid(columns: columns, spacing: 1) {
                        ForEach(movieList1, id: \.self) { index in
                            
                            NavigationLink {
                                ExploreDetailView(imageName: "\(index)")
                            } label: {
                                Image("\(index)")
                                    .resizable()
                                    .scaledToFit()
                                    .frame(minHeight: 200)
                                    .background(Color(.systemBackground))
                                    
                            }
//                            .frame(height: 200)
                        }
                    }
                    
                }
                .padding(.top)
            }
            .navigationTitle("Explore")
            .navigationBarTitleDisplayMode(.inline)
            .background(Color(.systemBackground))
        }
    }

}

#Preview {
    ExploreView()
}


