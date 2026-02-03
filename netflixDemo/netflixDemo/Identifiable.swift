//
//  Identifiable.swift
//  netflixDemo
//
//  Created by SKLZTECT on 03/02/26.
//

import Foundation

import Foundation

struct TodoItem: Identifiable {
    var id = UUID() // A unique identifier
    let name: String
}
