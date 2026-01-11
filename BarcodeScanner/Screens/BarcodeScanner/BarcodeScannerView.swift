//
//  ContentView.swift
//  BarcodeScanner
//
//  Created by Mehmet Güler on 11.01.2026.
//

import SwiftUI

struct BarcodeScannerView: View {

    @StateObject var viewModel = BarcodeScannerViewModel()
    
    var body: some View {
        NavigationView {
            VStack{
                ScannerView(
                    scannedCode: $viewModel.scannedCode,
                    alertItem: $viewModel.alertItem
                )
                    .frame(maxWidth: .infinity, maxHeight: 300)
                
                Spacer().frame(height: 50)
                
                Label("Scanned Barcode", systemImage: "barcode.viewfinder")
                    .font(.title)
                
                Text(viewModel.statusText)
                    .bold(true)
                    .font(.largeTitle)
                    .foregroundStyle(viewModel.statusTextColor)
                    .padding()

            }
            .navigationTitle("Barcode Scanner")
            .alert(item: $viewModel.alertItem) { item in
                Alert(
                    title:Text(item.title),
                    message: Text(item.message),
                    dismissButton: item.dismissButton)
            }
           
        }
    }
}

#Preview {
    BarcodeScannerView()
}
