//
//  NetworkManager.swift
//  NetworkManager
//
//  Created by Cihan Yilmaz on 27/10/2025.
//

import Foundation

struct NetworkManager {
    static func fetch<T: Decodable> (from url: URL) async throws -> T {
        let (data, response) = try await URLSession.shared.data(from: url)
        
        let decodedData = try JSONDecoder().decode(T.self, from: data)
        
        return decodedData
    }
}
