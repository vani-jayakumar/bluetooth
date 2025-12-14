//
//  BluetoothViewModel.swift
//  BluetoothScanner
//
//  Created by abbas m h on 14/12/25.
//

import SwiftUI
import Combine

class BluetoothViewModel: ObservableObject {
    @Published var devices: [Device] = []
    @Published var isScanning: Bool = false
    @Published var isReadyToRefresh: Bool = false
    
    private var allDevices: [Device] = []
    private var scanTimer: Timer?
    private var currentIndex: Int = 0
    
    init() {
        loadJSON()
    }
    
    private func loadJSON() {
        do {
            allDevices = try JSONParserManager().loadDevices()
        } catch {
            print("JSON Load Error:", error)
        }
    }
    
    func startScan() {
        guard !isScanning else { return }
        guard currentIndex < allDevices.count else { scanAgain()
            return }
        
        isScanning = true
        scanTimer = Timer.scheduledTimer(withTimeInterval: 1.0,
                                         repeats: true) { [weak self] _ in
            self?.revealNextDevice()
        }
        isReadyToRefresh = true
    }
    func stopScan() {
        isScanning = false
        scanTimer?.invalidate()
        scanTimer = nil
        isReadyToRefresh = true
    }

    
    func scanAgain() {
        stopScan()
        resetScanState()
        startScan()
    }
    
    // MARK: - Scan Logic
    private func revealNextDevice() {
        guard currentIndex < allDevices.count else {
            stopScan()
            return
        }
        
        let device = allDevices[currentIndex]
        
        if !devices.contains(where: { $0.id == device.id }) {
            devices.append(device)
        }
        
        currentIndex += 1
    }
    
    private func resetScanState() {
        devices.removeAll()
        currentIndex = 0
    }
}


class JSONParserManager {
    
    func loadDevices() throws -> [Device] {
        guard let url = Bundle.main.url(forResource: "Devices", withExtension: "json") else {
            throw NSError(domain: "JSON not found", code: 404)
        }

        let data = try Data(contentsOf: url)
        let decoder = JSONDecoder()
        let response = try decoder.decode(DevicesModel.self, from: data)
        return response.advertisements ?? []
    }
}
