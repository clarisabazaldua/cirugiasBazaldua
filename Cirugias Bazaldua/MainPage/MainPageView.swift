//
//  MainPageView.swift
//  Cirugias Bazaldua
//
//  Created by Clarisa Bazaldua on 17/12/26.
//

import SwiftUI

let mainPageMenu:[String:AnyView] = ["Registra Nueva Cirugia": AnyView(NewSurgeryView()), "Consulta Tabla": AnyView(SurgeriesView()), "Resumen": AnyView(SummaryMainPageView()), "Pagos Pendientes": AnyView(Color.blue)]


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
                    ForEach(Array(mainPageMenu.keys),id: \.self){ key in
                        NavigationLink(destination:mainPageMenu[key]){
                            Text(key)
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
