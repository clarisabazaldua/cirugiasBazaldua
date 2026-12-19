//
//  PendingPaymentsView.swift
//  Cirugias Bazaldua
//
//  Created by Clarisa Bazaldua on 18/12/26.
//

import SwiftUI

struct PagosPendientes: Identifiable, Hashable{
    var persona:String
    var pago:Float
    var id = UUID()
    init(_ persona: String, _ pago: Float) {
        self.persona = persona
        self.pago = pago
    }
    
}

struct PendingPaymentsView: View {
    var pagosPendientes = [PagosPendientes("Alma", 123.2), PagosPendientes("Regina", 3479.12)]
    var body: some View {
        VStack{
            Text("Pagos Pendientes").font(.largeTitle).bold().padding(30)
            List{
                ForEach(pagosPendientes, id: \.self){ pagos in
                    HStack{
                        Text("\(pagos.persona)")
                        Spacer()
                        Text("\(pagos.pago)")
                    }
                }
            }
        }
    }
}

#Preview {
    PendingPaymentsView()
}
