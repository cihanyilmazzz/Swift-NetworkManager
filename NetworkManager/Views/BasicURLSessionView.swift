//
//  BasicURLSessionView.swift
//  NetworkManager
//
//  Created by Cihan Yilmaz on 27/10/2025.
//

import SwiftUI




 struct BasicURLSessionView: View {
     @StateObject var vm = BasicURLSessionViewModel()
     
     var body: some View {
         VStack {
             Text("Name: \(vm.name)")
                 .padding(.bottom, 16)
                 
             Text("Weapons: \(vm.weapons.joined(separator: ", "))")
         }
         .onAppear {
             vm.fetchData(id: 1)
         }
     }
 }

 #Preview {
     BasicURLSessionView()
 }
 
