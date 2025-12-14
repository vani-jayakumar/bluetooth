//
//  DevicesModel.swift
//  BluetoothScanner
//
//  Created by abbas m h on 14/12/25.
//

// MARK: - Welcome
struct DevicesModel: Codable {
    let advertisements: [Device]?
}

// MARK: - Advertisement
struct Device: Codable, Identifiable,Hashable {
    
    let id, name,type, profile: String?
    let rssi, battery: Int?
    let deviceData: DeviceData?
}

// MARK: - AdvertisingData
struct DeviceData: Codable,Hashable {
    let serviceUUIDs: [String]?
    let manufacturerData: String?
    let txPowerLevel: Int?
}
