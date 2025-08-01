//
//  AddEventHandler.swift
//  EventKitDemo
//
//  Created by Luiz Seibel on 25/09/24.
//

import Foundation
import Contacts
import Intents
import MapKit

class AddEventHandler {
    
    static var eventCount: [String: Int] = [:]{
        didSet{
            saveEventCount()
        }
    }
    
    static var shared = AddEventHandler()
    
    let spokenPhrase = "Add event to calendar"
    
    var reservation: INReservation?
    var event: INTicketedEvent?
    
    private init() {
        
        AddEventHandler.loadEventCount()
    }
    
    func reciveAndDonateInteraction(eventData: CalendarEvent) {
        reciveInteraction(eventData: eventData)
        donateInteraction()
    }
    
    // Função que recebe os dados do evento e faz a doação da interação
    func reciveInteraction(eventData: CalendarEvent) {
        reservation = nil
        event = nil

        //print("Event Data: \(eventData)")
        
        let eventName = getUniqueEventName(for: eventData.name)
        
        let calendar = Calendar.current
        let myEventStart = calendar.dateComponents([.year, .month, .day, .hour, .minute], from: eventData.startDate)
        let myEventEnd = calendar.dateComponents([.year, .month, .day, .hour, .minute], from: eventData.endDate)
        
        let duration = INDateComponentsRange(start: myEventStart, end: myEventEnd)
        
        let coordinate = CLLocationCoordinate2D(latitude: eventData.latitude, longitude: eventData.longitude)
        
        let addressDictionary: [String: Any] = [
            CNPostalAddressStreetKey: eventData.street,
            CNPostalAddressCityKey: eventData.city,
            CNPostalAddressStateKey: eventData.state,
            CNPostalAddressPostalCodeKey: eventData.postalCode,
            CNPostalAddressCountryKey: eventData.country,
            CNPostalAddressISOCountryCodeKey: eventData.isoCountryCode
        ]
        
        let location = MKPlacemark(coordinate: coordinate, addressDictionary: addressDictionary)
        
        event = INTicketedEvent(category: .unknown, name: eventName, eventDuration: duration, location: location)
        
        let reservationReference = INSpeakableString(vocabularyIdentifier: UUID().uuidString, spokenPhrase: eventData.name, pronunciationHint: nil)
        
        reservation = INTicketedEventReservation(
            itemReference: reservationReference,
            reservationNumber: "",
            bookingTime: Date(),
            reservationStatus: .confirmed,
            reservationHolderName: "",
            actions: nil,
            reservedSeat: nil,
            event: event!
        )
    }
    
    // Função que retorna um nome de evento único com base no número de vezes que ele foi registrado
    private func getUniqueEventName(for eventName: String) -> String {
            
        if let count = AddEventHandler.eventCount[eventName] {
            
                let newCount = count + 1
                AddEventHandler.eventCount[eventName] = newCount
                return "\(eventName) (\(newCount))"
            } else {
                
                AddEventHandler.eventCount[eventName] = 0
                return eventName
            }
    }
    
    // Função para doar a interação para o sistema
    private func donateInteraction() {
        guard let reservation = reservation else { return }
        
        let intent = INGetReservationDetailsIntent(
            reservationContainerReference: reservation.itemReference,
            reservationItemReferences: [reservation.itemReference]
        )
        
        let intentResponse = INGetReservationDetailsIntentResponse(code: .success, userActivity: nil)
        intentResponse.reservations = [reservation]
        
        let interaction = INInteraction(intent: intent, response: intentResponse)
        interaction.direction = .outgoing
        
        interaction.donate { error in
            if let error = error {
                print("Erro ao doar a interação: \(error.localizedDescription)")
            } else {
                print("Interação doada com sucesso.")
            }
        }
    }
    
    // Função para salvar o dicionário eventCount no UserDefaults
    static private func saveEventCount() {
        UserDefaults.standard.set(eventCount, forKey: "eventCount")
    }

    // Função para carregar o dicionário eventCount do UserDefaults
    static private func loadEventCount() {
        if let savedEventCount = UserDefaults.standard.dictionary(forKey: "eventCount") as? [String: Int] {
            eventCount = savedEventCount
        }
    }
}


