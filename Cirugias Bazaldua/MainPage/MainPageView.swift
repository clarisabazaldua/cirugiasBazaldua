//
//  MainPageView.swift
//  Cirugias Bazaldua
//
//  Created by Clarisa Bazaldua on 17/12/26.
//

import SwiftUI

let mainPageMenu = ["Registra Nueva Cirugia", "Consulta Tabla", "Resumen", "Pagos Pendientes"]

struct MainPageView: View {
    @State var currentDate: Date = Date()
    let dateFormatter = DateFormatter()
    var body: some View {
        NavigationStack{
            VStack{
                HStack{
                    Text("Hola, Dr. Manuel Bazaldua").font(.title2).bold()
                    Spacer()
                    Image(systemName: "bell")
                }.frame(maxWidth: .infinity).padding()
                HStack{
                    Text("Hoy es: \(currentDate.formatted(date: .abbreviated, time:.omitted))").padding([.leading], 20)
                    Spacer()
                }
                
                List{
                    ForEach(mainPageMenu,id: \.self){ option in
                        NavigationLink(destination:NewSurgeryView()){
                            Text(option)
                        }
                    }
                }
            }
        }
    }
}

#Preview {
    MainPageView()
}
