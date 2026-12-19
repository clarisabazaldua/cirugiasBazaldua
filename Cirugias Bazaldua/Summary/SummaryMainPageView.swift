//
//  SummaryMainPageView.swift
//  Cirugias Bazaldua
//
//  Created by Clarisa Bazaldua on 18/12/26.
//

import SwiftUI

struct SummaryMainPageView: View {
    var body: some View {
        TabView {
            Tab("Resumen", systemImage: "list.clipboard.fill") {
                SummaryView()
            }
            
            
            Tab("Pagos Pendientes", systemImage: "exclamationmark.circle") {
                PendingPaymentsView()
            }
            
        }
    }
}

#Preview {
    SummaryMainPageView()
}
