//
//  BookingVM.swift
//  BookingPhoto
//
//  Created by Bảo Toàn on 3/1/26.
//

import Foundation

@MainActor
final class BookingViewModel {
    // UI bind callback này để render lại khi state đổi.
    var onStateChange: (() -> Void)?

    private(set) var errMess: String? {
        didSet { onStateChange?() }
    }

    private(set) var isLoading: Bool = false {
        didSet { onStateChange?() }
    }

    private(set) var listPackage: [Package] = [] {
        didSet { onStateChange?() }
    }

    private let packageService: PackageService

    init(packageService: PackageService = PackageService()) {
        self.packageService = packageService
    }

    // Gọi API và lưu data vào listPackage.
    func getPackage() async {
        isLoading = true
        errMess = nil

        do {
            listPackage = try await packageService.API_Package()
            print("✅ Package count: \(listPackage.count)")
        } catch {
            errMess = error.localizedDescription
            print("❌ BookingVM error: \(error)")
            print("❌ BookingVM errorDescription: \(error.localizedDescription)")
        }

        isLoading = false
    }
}
