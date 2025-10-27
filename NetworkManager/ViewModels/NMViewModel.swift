//
//  NMViewModel.swift
//  NetworkManager
//
//  Created by Cihan Yilmaz on 27/10/2025.
//

import Foundation
import Combine

@MainActor
class CharacterViewModel: ObservableObject {
    @Published var character: Character?
    
    func fetchCharacter(id: Int) async {
        guard let url = APIConstants.CharacterURL(id: id) else {
            print("Invalid URL")
            return
        }
        
        do {
            let result: Character = try await NetworkManager.fetch(from: url)
            self.character = result
        } catch {
            print("Failed to fetch character: ", error)
        }
    }
    
}
