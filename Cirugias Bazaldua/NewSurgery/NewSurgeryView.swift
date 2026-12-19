//
//  MainPageView.swift
//  Cirugias Bazaldua
//
//  Created by Clarisa Bazaldua on 17/12/26.
//

import SwiftUI

struct NewSurgeryView: View {
    var hospitales = ["Christus Mugerza", "Ginequito", "Angeles", "Doctor's"]
    var insurances = ["AXXA", "GNP"]
    @State var insurance = ""
    @State var surgeryDate: Date = Date()
    @State var patient: String = ""
    @State var hospital = ""
    @State var surgery: String = ""
    @State var totalCharge: String = ""
    @State var referrer: String = ""
    @State var anesthesiologist: String = ""
    @State var assistant: String = ""
    @State var bill = ""
    @State var paymentMethod = ""
    
    
    private static let formatter: NumberFormatter = {
        let formatter = NumberFormatter()
        formatter.numberStyle = .decimal
        return formatter
    }()
    
    
    
    let dateFormatter = DateFormatter()
    var body: some View {
        var addAssistant = false
        NavigationStack{
            VStack{
                HStack{
                    Text("Registra una Nueva Cirugía").font(.title2).bold()
                    Spacer()
                    Image(systemName: "bell")
                }.frame(maxWidth: .infinity).padding()
                
                Form{
                    Section(header: Text("Información General")){
                        TextField("Paciente", text: $patient)
                        Picker( "Hospital",selection: $hospital){
                            ForEach(hospitales, id:\.self ){selection in
                                Text(selection)
                            }
                        }.pickerStyle(.navigationLink)
                        
                        TextField("Cirugia", text: $surgery)
                        Picker( "Seguros" ,selection: $insurance){
                            ForEach(insurances, id:\.self ){selection in
                                Text(selection)
                            }
                        }.pickerStyle(.navigationLink)
                        
                        DatePicker("Fecha de Cirugia",selection: $surgeryDate,displayedComponents: [.date]).datePickerStyle(.automatic)
                        
                    }
                    Section(header: Text("Cobro Total")){
                        TextField("Cobro Total $", value: $totalCharge, formatter: Self.formatter).keyboardType(.decimalPad)
                    }
                    Section(header: Text("Doctores")){
                        TextField("Referidor", text: $referrer)
                        NavigationLink("Anestesiologo", destination: SelectOptionView(participantType: "Anestesiologo"))
                        NavigationLink("Ayudante", destination: SelectOptionView(participantType: "Ayudante"))
                        Button("+ Añadir Ayudante"){
                            addAssistant = true
                            print(addAssistant)
                        }
                    }
                    Section(header: Text("Detalles de Pago")){
                        TextField("Neto", value: $totalCharge, formatter: Self.formatter).keyboardType(.decimalPad)
                        TextField("Factura", text: $bill)
                        DatePicker("Fecha de Cirugia",selection: $surgeryDate,displayedComponents: [.date]).datePickerStyle(.automatic)
                        TextField("Método de Pago", text: $paymentMethod)
                    }
                }
            
                Button("Guardar Cirugia"){
                    //Button to Save Surgery
                }.buttonStyle(.borderedProminent).padding(20)
            }
        }
    }
}


#Preview {
    NewSurgeryView()
}
