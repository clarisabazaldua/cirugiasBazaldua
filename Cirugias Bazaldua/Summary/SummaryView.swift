//
//  SummaryView.swift
//  Cirugias Bazaldua
//
//  Created by Clarisa Bazaldua on 18/12/26.
//

import SwiftUI


struct SummaryView: View {
    @State var month = ""
    @State var totalCases = 0
    @State var incomeEnsurance = 0
    @State var incomePrivate = 0
    var body: some View {
        VStack{
            Text("Resumen").font(.largeTitle).bold().padding(30)
            
            GroupBox {
                HStack{
                    Text("Total de casos")
                    Spacer()
                    Text("\(totalCases)")
                }
            }.padding(30)
            
            HStack{
                Text("Ingresos").padding([.leading, .trailing],30).font(.title)
                Spacer()
            }
            GroupBox{
                HStack{
                    VStack{
                        Text("Por Seguro")
                        Text("\(incomeEnsurance)")
                    }
                    Spacer()
                    VStack{
                        Text("Particular")
                        Text("\(incomePrivate)")
                    }
                }.frame(maxWidth: .infinity)
            }.padding([.leading, .trailing],30)
        }
        Spacer()
        
        
    }
}


#Preview {
    SummaryView()
}
