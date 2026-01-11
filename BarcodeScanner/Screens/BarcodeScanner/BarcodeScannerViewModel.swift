//
//  BarcodeScannerViewModel.swift
//  BarcodeScanner
//
//  Created by Mehmet Güler on 11.01.2026.
//

import SwiftUI
internal import Combine

final class BarcodeScannerViewModel: ObservableObject {
    
    @Published var scannedCode = ""
    @Published var alertItem : AlertItem?
    
    var statusText: String {
        scannedCode.isEmpty ? "Scan a code" : "Code scanned: \(scannedCode)"
    }
    
    var statusTextColor: Color {
        scannedCode.isEmpty ? .red : .green
    }
}
