//
//  SurgeriesView.swift
//  Cirugias Bazaldua
//
//  Created by Clarisa Bazaldua on 18/12/26.
//

import SwiftUI
import Foundation

struct CompactableTable: View {
    #if os(iOS) || os(visionOS)
    @Environment(\.horizontalSizeClass) private var horizontalSizeClass
    private var isCompact: Bool { horizontalSizeClass == .compact }
    #else
    private let isCompact = false
    #endif
    private let people = [
       Surgery(patient: "Fransisco", hospital: "Christus Murgerza", diagnosis: "Apendicitis", surgery: "Apendecticomia", surgeryDate: Date(), ensurance: "AXXA"),
       Surgery(patient: "Patricio", hospital: "Ginequito", diagnosis: "Apendicitis", surgery: "Apendecticomia", surgeryDate: Date(), ensurance: "GNP")
   ]
    @State private var sortOrder = [KeyPathComparator(\Surgery.patient)]

    var body: some View {
        Table(people, sortOrder: $sortOrder) {
            TableColumn("Given Name", value: \.patient) { person in
                VStack(alignment: .leading) {
                    Text(isCompact ? person.hospital : person.patient)
                    if isCompact {
                        Text(person.diagnosis)
                            .foregroundStyle(.secondary)
                    }
                }
            }
            //TableColumn("Family Name", value: \.surgery)
            //TableColumn("E-Mail Address", value: \.ensurance)
        }
        
    }
}


struct SurgeriesView: View {
    @State var month:String = "Mes Seleccionado"
    
    let months = ["Jan","Feb", "Mar", "Apr","May","Jun","Jul","Ago","Sep", "Oct", "Nov", "Dic"]
    
    var body: some View {
        NavigationView{
            VStack{
                Text("Cirugias del Mes").font(.largeTitle).bold()
                HStack{
                    Text("\(month)")
                    Picker("Mes",selection: $month) {
                        ForEach(months, id: \.self){ month in
                            Text(month)
                        }
                    }.pickerStyle(.menu)
                }
                CompactableTable()
            }
        }
    }
}

#Preview {
    SurgeriesView()
}
