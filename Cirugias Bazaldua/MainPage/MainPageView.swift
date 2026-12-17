//
//  MainPageView.swift
//  Cirugias Bazaldua
//
//  Created by Clarisa Bazaldua on 17/12/26.
//

import SwiftUI

struct MainPageView: View {
    var body: some View {
        VStack{
            Text("Hola, Dr. Manuel Bazaldua").font(.title).padding(30).bold()
            Form {
                Section{
                    NavigationLink(destination: Color.red){
                        Text("Registrar Nueva Cirugia")
                    }
                    NavigationLink(destination: Color.red){
                        Text("Registrar Nueva Cirugia")
                    }
                    NavigationLink(destination: Color.red){
                        Text("Registrar Nueva Cirugia")
                    }
                    NavigationLink(destination: Color.red){
                        Text("Registrar Nueva Cirugia")
                    }
                    NavigationLink(destination: Color.red){
                        Text("Registrar Nueva Cirugia")
                    }
                }
            }
        }
    }
}

#Preview {
    MainPageView()
}
