//
//  ContentView.swift
//  EventKitDemo
//
//  Created by Luiz Seibel on 25/09/24.
//

import SwiftUI

struct ContentView: View {
    
    let addEventHandler = AddEventHandler.shared
    
//    let myEvent = CalendarEvent(
//        name: "Reunião de Equipe",
//        startDate: Date(), // Data de início atual
//        endDate: Date().addingTimeInterval(3600), // Evento com duração de 1 hora
//        locationName: "Escritório Central",
//        latitude: 37.33072,
//        longitude: -122.02962,
//        street: "1 Infinite Loop",
//        city: "Cupertino",
//        state: "CA",
//        postalCode: "95014",
//        country: "United States",
//        isoCountryCode: "US"
//    )
    
    let myEvent = CalendarEvent(
        name: "Reunião de Equipe",
        startDate: Date().addingTimeInterval(7 * 24 * 3600), // Data de início daqui a uma semana
        endDate: Date().addingTimeInterval(7 * 24 * 3600 + 3600), // Evento com duração de 1 hora
        locationName: "Escritório Central",
        latitude: 37.33072,
        longitude: -122.02962,
        street: "1 Infinite Loop",
        city: "Cupertino",
        state: "CA",
        postalCode: "95014",
        country: "United States",
        isoCountryCode: "US"
    )

    var body: some View {
        VStack {
            Button(action: {
                
                addEventHandler.reciveAndDonateInteraction(eventData: myEvent)
            }, label: {
                Text("Adicionar Evento")
                    .padding()
                    .background(Color.blue)
                    .foregroundColor(.white)
                    .cornerRadius(8)
            })
        }
        .padding()
    }
}

#Preview {
    ContentView()
}
