//
//  ReactionView.swift
//  netflixDemo
//
//  Created by Shourya Saxena on 03/02/26.
//
import SwiftUI

struct ReactionView: View {

    let icon: String

    var body: some View {
        HStack(spacing: 5) {
            Image(systemName: icon)
                .resizable()
                .frame(width: 20, height: 20)

            Text("\(Int.random(in: 0...10000))")
                .font(.system(size: 12, weight: .semibold))
        }
    }
}

