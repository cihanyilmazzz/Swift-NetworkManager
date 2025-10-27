//
//  APIConstants.swift
//  NetworkManager
//
//  Created by Cihan Yilmaz on 27/10/2025.
//

import Foundation

struct APIConstants {
    static let baseURL = "https://lotrapi.co/api/v1/"
    
    static func CharacterURL(id: Int) -> URL? {
        URL(string: "\(baseURL)characters/\(id)")
    }
}
