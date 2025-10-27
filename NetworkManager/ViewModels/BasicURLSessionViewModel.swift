//
//  BasicURLSession.swift
//  NetworkManager
//
//  Created by Cihan Yilmaz on 27/10/2025.
//

import Foundation
import Combine


@MainActor
class BasicURLSessionViewModel: ObservableObject {
    
    @Published var name: String = ""
    @Published var weapons: [String] = []
    
    func fetchData(id: Int) {
        guard let url = URL(string: "https://lotrapi.co/api/v1/characters/\(id)") else {
            print("Invalid URL")
            return
        }
        
        URLSession.shared.dataTask(with: url) { data, response, error in
            
            if let error = error {
                print(error.localizedDescription)
                return
            }
            
            guard let data = data else {
                print("No data returned")
                return
            }
            
            do {
                let decodedData = try JSONDecoder().decode(Character.self, from: data)
                
                self.name = decodedData.name
                self.weapons = decodedData.weapons
                
            } catch {
                print(error)
            }
            
        }.resume()
    }
}

