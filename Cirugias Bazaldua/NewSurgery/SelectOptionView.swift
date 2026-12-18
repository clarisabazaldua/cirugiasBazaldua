//
//  SelectOptionView.swift
//  Cirugias Bazaldua
//
//  Created by Clarisa Bazaldua on 17/12/26.
//
import SwiftUI


struct SelectOptionView: View {
    private var participantType:String
    @State private var fee:Float
    @State private var name:String
    private static let formatter: NumberFormatter = {
            let formatter = NumberFormatter()
            formatter.numberStyle = .decimal
            return formatter
        }()
    
    
    init(participantType:String) {
        self.participantType = participantType
        self.fee = 0
        self.name = ""
    }
    var body: some View {
        NavigationStack{
            VStack{
                HStack{
                    Spacer()
                    Text("\(participantType)").font(.title2).bold()
                    Spacer()
                   
                }.frame(maxWidth: .infinity).padding()
                Form{
                    TextField("\(participantType)", text: $name)
                    TextField("Honorarios", value: $fee, formatter: Self.formatter).keyboardType(.numberPad)
                    }
                }
            }
            Spacer()
        }
    }


#Preview {
    SelectOptionView(participantType: "Anestesiologo")
}

