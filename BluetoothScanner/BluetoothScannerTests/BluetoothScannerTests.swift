//
//  BluetoothScannerTests.swift
//  BluetoothScannerTests
//
//  Created by abbas m h on 14/12/25.
//

import Testing
@testable import BluetoothScanner

struct BluetoothScannerTests {

    @Test
       func startScanAddsAtLeastOneDevice() async throws {
           // GIVEN
           let viewModel = BluetoothViewModel()
           #expect(viewModel.devices.isEmpty)

           // WHEN
           viewModel.startScan()

           // wait for timer (1 second)
           try await Task.sleep(for: .seconds(1.2))

           // THEN
           #expect(!viewModel.devices.isEmpty)
       }

}
