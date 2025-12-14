//
//  DeviceDetailView.swift
//  BluetoothScanner
//
//  Created by abbas m h on 14/12/25.
//
import SwiftUI
struct DeviceDetailView: View {
    let device: Device

    var body: some View {
        ScrollView {
            VStack(spacing: 20) {

                // Icon
                Image(systemName: "headphones")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 80, height: 80)
                    .padding(.top)

                // Name
                Text(device.name ?? "")
                    .font(.title2)
                    .bold()

                // Details
                DetailCard(title: "Signal Strength (RSSI)",
                           value: "\(device.rssi, default: "") dBm")

                DetailCard(title: "Battery",
                           value: "\(device.battery, default: "")%")

                DetailCard(title: "Type",
                           value: device.type?.capitalized ?? "")

                DetailCard(title: "Bluetooth Profile",
                           value: device.profile ?? "")

                // About Bluetooth
                VStack(alignment: .leading, spacing: 8) {
                    Label("About Bluetooth", systemImage: "info.circle")
                        .font(.headline)

                    Text("The values displayed on screen are simulated for testing purposes and do not represent actual hardware data.")
                        .font(.footnote)
                        .foregroundColor(.secondary)
                }
                .padding()
                .background(Color(.secondarySystemBackground))
                .cornerRadius(12)
            }
            .padding()
        }
        .navigationTitle("Device Details")
        .navigationBarTitleDisplayMode(.inline)
    }
}


struct DetailCard: View {
    let title: String
    let value: String

    var body: some View {
        HStack {
            Text(title)
            Spacer()
            Text(value)
                .foregroundColor(.secondary)
        }
        .padding()
        .background(Color(.secondarySystemBackground))
        .cornerRadius(12)
    }
}
