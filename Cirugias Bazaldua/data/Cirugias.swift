import Foundation

struct Surgery: Identifiable {
    //General
    let id = UUID()
    let patient: String
    var hospital: String
    var diagnosis: String
    var surgery: String
    var surgeryDate: Date
    var ensurance: String

    //doctors and distribution
    var referrer: String
    var doctorFee: Float
    var anesthesiologist: String
    var anesthesiologistFee: Float
    var assistant: [String]
    var assistantFee: [Float]

    //Charge
    var totalCharge: Float  // this field when its private insurance
    var subtotal: Float
    var net: Float  //Calculated
    var bill: String  // must be Optional
    var paymentDate: Date?  // must be Optional
    var paymentMethod: String  // must be Optional
    var isPaid: Bool = false

    init(
        //General
        patient: String,
        hospital: String,
        diagnosis: String,
        surgery: String,
        surgeryDate: Date,
        ensurance: String,
        /*
        //doctors and distribution
        anesthesiologist:String,
        assistant:String,

        //Charge
        subtotal:Float,
        net:Float,
        bill:String,
        paymentDate:Date,
        paymentMethod: String = ""
         */
    ) {

        self.patient = patient
        self.hospital = hospital
        self.diagnosis = diagnosis
        self.surgery = surgery
        self.surgeryDate = surgeryDate
        self.ensurance = ensurance
        self.referrer = ""
        self.doctorFee = 0
        self.anesthesiologist = ""
        self.anesthesiologistFee  = 0
        self.assistant = []
        self.assistantFee = []

        //Charge
        self.totalCharge = 0 // this field when its private insurance
        self.subtotal = 0
        self.net = 0//Calculated
        self.bill = ""  // must be Optional
        self.paymentDate = nil  // must be Optional
        self.paymentMethod = ""  // must be Optional
        self.isPaid = false
    }

}
