//
//  CalendarEvent.swift
//  EventKitDemo
//
//  Created by Luiz Seibel on 26/09/24.
//

import Foundation

// Struct para representar um evento de calendário
struct CalendarEvent {
    let name: String
    let startDate: Date
    let endDate: Date
    let locationName: String
    let latitude: Double
    let longitude: Double
    let street: String
    let city: String
    let state: String
    let postalCode: String
    let country: String
    let isoCountryCode: String
}
