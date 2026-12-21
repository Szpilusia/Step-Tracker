
import SwiftUI

struct HealthDataListView: View {
    
    @State private var isShowingData = false
    @State private var addDataDate: Date = .now
    @State private var valueToAdd: String = ""
    var metric: HealthMetricContext
    
    var body: some View {
        List(0..<28) { i in
            HStack {
                Text(Date(), format: .dateTime.day().month(.wide).year())
                Spacer()
                Text(1000, format: .number.precision(.fractionLength(metric == .steps ? 0 : 1)))
            }
        }
        .navigationTitle(metric.title)
        .sheet(isPresented: $isShowingData){
            addDataView
        }
        .toolbar{
            Button("Add data", systemImage: "plus"){
                isShowingData = true
            }
        }
    }
    
    
    var addDataView: some View {
        NavigationStack{
            Form{
                DatePicker("Add Picker", selection: $addDataDate, displayedComponents: .date)
                HStack{
                    Text(metric.title)
                    Spacer()
                    TextField("Value", text: $valueToAdd)
                        .multilineTextAlignment(.leading)
                        .frame(width: 140)
                        .keyboardType(metric == .steps ? .numberPad : .decimalPad)
                }
               
            }
            .navigationTitle(metric.title)
            .toolbar{
                ToolbarItem(placement: .topBarTrailing){
                    Button("Add Data"){
                        //Do Code Later
                    }
                }
                
                ToolbarItem(placement: .topBarLeading){
                    Button("Dismiss"){
                        isShowingData = false
                    }
                }
            }
        }
    }
}

#Preview {
    HealthDataListView(metric: .weight)
}
