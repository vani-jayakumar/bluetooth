//
//  DeviceRow.swift
//  BluetoothScanner
//
//  Created by abbas m h on 14/12/25.
//
import SwiftUI

struct DeviceRow: View {
    let device: Device

    var body: some View {
        HStack {
            VStack(alignment: .leading, spacing: 4) {
                Text(device.name ?? "")
                    .font(.headline)

                Text("\(device.rssi ?? 0) dBm")
                    .font(.caption)
                    .foregroundColor(.primary)
            }

            Spacer()

            Image(systemName: "chevron.right")
                .foregroundColor(.gray)
        }
        .padding()
        .background(Color(.secondarySystemBackground))
        .cornerRadius(12)
    }
}
