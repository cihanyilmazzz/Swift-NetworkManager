//
//  Model.swift
//  NetworkManager
//
//  Created by Cihan Yilmaz on 27/10/2025.
//

import Foundation
import Combine

struct Character: Codable {
    let id: Int
    let name: String
    let height: String
    let hairColor: String
    let eyeColor: String
    let gender: String
    let weapons: [String]
    
    enum CodingKeys: String, CodingKey {
        case id, name, height, gender, weapons
        case hairColor = "hair_color"
        case eyeColor = "eye_color"
    }
}
