//
//  BluetoothListView.swift
//  BluetoothScanner
//
//  Created by abbas m h on 14/12/25.
//

import SwiftUI

struct BluetoothListView: View {
    
    @StateObject var viewModel: BluetoothViewModel = .init()
    @State private var selectedDevice: Device?
    var body: some View {
        NavigationStack {
            VStack(spacing: 20) {
               
                // Buttons
                HStack(spacing: 12) {
                    Spacer()
                    Button {
                        viewModel.startScan()
                    } label: {
                        Label("Find", systemImage: "magnifyingglass")
                    }
                    .buttonStyle(.borderedProminent)
                    .disabled(viewModel.isScanning)
                    Button {
                        viewModel.stopScan()
                    } label: {
                        Label("Stop", systemImage: "stop.circle")
                    }
                    .disabled(!viewModel.isScanning)
                    .buttonStyle(.bordered)
                }
                .padding(.top, 20)
                
                // Scanning Indicator
                if viewModel.isScanning {
                    HStack(spacing: 10) {
                        Text("Scanning for Devices...")
                            .foregroundColor(.secondary)
                        Spacer()
                        ProgressView()
                            .frame(width: 32, height: 32)
                    }
                }
                
                // Device List
                ForEach(viewModel.devices) { device in
                    DeviceRow(device: device)
                        .onTapGesture {
                            selectedDevice = device
                        }
                }
            }
            .navigationDestination(item: $selectedDevice) { device in
                DeviceDetailView(device: device)
            }
            .padding(.horizontal)
            .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
            .navigationTitle("Bluetooth")
            .toolbarTitleDisplayMode(.inlineLarge)
            .toolbar {
                if viewModel.isReadyToRefresh {
                    ToolbarItem(placement: .navigationBarTrailing) {
                        Button {
                            viewModel.scanAgain()
                        } label: {
                            Image(systemName: "arrow.clockwise")
                        }
                        .disabled(viewModel.isScanning)
                    }
                }
            }
        }
    }
}

#Preview {
    BluetoothListView()
}
