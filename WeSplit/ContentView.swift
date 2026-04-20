//
//  ContentView.swift
//  WeSplit
//
//  Created by Pedro Monteiro on 17/04/26.
//

import SwiftUI

struct ContentView: View {
    @State private var checkAmount = 0.0
    @State private var numberOfPeople = 0
    @State private var tipPercentage = 0.2
    @FocusState private var amountisFocused: Bool
    
    let tipPercentages = [0.0, 0.1, 0.15, 0.2, 0.25]
    
    var grandTotal: Double {
        checkAmount * (1 + tipPercentage)
    }
    
    var totalPerPerson: Double {
        // calculate the total per person
        let peopleCount = Double(numberOfPeople + 2)
        let amountPerPerson = grandTotal / peopleCount
        
        return amountPerPerson
        
    }
    
    var body: some View {
        NavigationStack {
            Form {
                
// Insert Crew Data Section
                Section("Insert the Check Details") {
                    TextField(
                        "Check Amount",
                        value: $checkAmount,
                        format: .currency(code: Locale.current.currency?.identifier ?? "USD"))
                    .keyboardType(.decimalPad)
                    .focused($amountisFocused)
                    
                    Picker("Number of People", selection: $numberOfPeople) {
                        ForEach(2..<100) {
                            Text("\($0) people")
                        }
                    }
                    .pickerStyle(.navigationLink)
                }
                
// Insert Tip Section
                Section("How much do you want to tip?") {
                    Picker("Picker Percentage", selection: $tipPercentage) {
                        ForEach(tipPercentages, id: \.self) {
                            Text($0, format: .percent)
                        }
                    }
                    .pickerStyle(.segmented)
                }
                
// Result Section
                Section("Total Amount"){
                    Text(grandTotal,
                         format: .currency(code: Locale.current.currency?.identifier ?? "USD"))
                }
                
// Amount Per Person Section
                Section("Amount Per Person") {
                    Text(totalPerPerson,
                         format: .currency(code: Locale.current.currency?.identifier ?? "USD"))
                }
            }
            .navigationTitle("WeSplit")
            .toolbar {
                if amountisFocused {
                    Button("Done") {
                        amountisFocused = false
                    }
                }
            }
        }
    }
}

#Preview {
    ContentView()
}

