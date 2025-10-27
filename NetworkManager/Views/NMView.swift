//
//  NMView.swift
//  NetworkManager
//
//  Created by Cihan Yilmaz on 27/10/2025.
//

import SwiftUI

struct NMView: View {
    @StateObject var vm = CharacterViewModel()
    
    var body: some View {
        VStack {
            if let result = vm.character {
                Text("Name: \(result.name)")
                    .padding(.bottom, 16)
                Text("Weapons: \(result.weapons.joined(separator: ", "))")
            }
        }
        .task {
            await vm.fetchCharacter(id: 1)
        }
    }
}

#Preview {
    NMView()
}
