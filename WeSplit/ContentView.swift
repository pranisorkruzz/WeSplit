//
//  ContentView.swift
//  WeSplit
//
//  Created by Pranish Poudel on 05/02/2026.
//

import SwiftUI

struct ContentView: View {
    
    @FocusState private var amountIsFocused: Bool

    
    @State private var checkAmount = 0.0
    @State private var numberOfPeople = 2
    @State private var tipPercentage = 20
    
    let tipPercentages = [10 , 15 , 20 , 25 , 0]
    
    var totalPerPerson: Double {
        let tipValue = checkAmount / 100 * tipSelection
        let grandTotal = checkAmount + tipValue
        let amountPerPerson = grandTotal / peopleCount

        return amountPerPerson
    }
    
    var peopleCount: Double{
        Double(numberOfPeople + 2)
    }
    
    var tipSelection: Double{
        Double(tipPercentage)
    }
    
    var grandTotal : Double {
        let tipValue = checkAmount / 100 * tipSelection
        
        return checkAmount + tipValue
    }
    
    var body: some View {
        NavigationStack{
            Form{
                Section{
                    TextField("Amount: ", value: $checkAmount , format: .currency(code: Locale.current.currency?.identifier ?? "USD"))
                        .keyboardType(.decimalPad)
                        .focused($amountIsFocused)
                    
                    Picker("Number of people" , selection: $numberOfPeople){
                        ForEach(2..<100){
                            Text("\($0) people")
                        }
                    }
                    
                }
                Section("How much tip do u want to leave?"){
                    Picker("TipPercentage", selection: $tipPercentage){
                        ForEach(0..<101){
                            Text($0 , format: .percent)
                        }
                    }
                    .pickerStyle(.navigationLink)
                }
                
                Section("Amount Per Person"){
                    Text(totalPerPerson, format: .currency(code: Locale.current.currency?.identifier ?? "USD"))
                }
                Section("Total amount for the check"){
                    Text(grandTotal, format: .currency(code: Locale.current.currency?.identifier ?? "USD"))

                }
            }
            
            .navigationTitle("WeSplit")
            .toolbar {
                if amountIsFocused {
                    Button("Done") {
                        amountIsFocused = false
                    }
                }
            }
        }
    }
}

#Preview {
    ContentView()
}
