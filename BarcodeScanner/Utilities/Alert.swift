//
//  Alert.swift
//  BarcodeScanner
//
//  Created by Mehmet Güler on 11.01.2026.
//

import SwiftUI

struct AlertItem: Identifiable {
    let id = UUID()
    let title : String
    let message : String
    let dismissButton : Alert.Button
}

struct AlertContext {
    static let invalidDeviceInput = AlertItem(
        title: "Invalid Device Input",
        message: "Something went wrong with the camera. Please try again later.",
        dismissButton: .default(Text("OK")))
    
    static let invalidScannedType = AlertItem(
        title: "Invalid Scanned Type",
        message: "The scanned value is not valid.",
        dismissButton: .default(Text("OK")))
}
