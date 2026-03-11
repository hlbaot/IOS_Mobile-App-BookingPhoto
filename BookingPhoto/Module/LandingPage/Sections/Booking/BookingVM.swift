//
//  BookingVM.swift
//  BookingPhoto
//
//  Created by Bảo Toàn on 3/1/26.
//

import Foundation

final class BookingViewModel {
    // MARK: - State

    // Callback để UI bind và render lại khi state đổi.
    var onStateChange: (() -> Void)?

    // Lưu lỗi để UI hiện thông báo.
    private(set) var errMess: String? {
        didSet { onStateChange?() }
    }

    // Loading khi đang gọi API get hoặc submit.
    private(set) var isLoading: Bool = false {
        didSet { onStateChange?() }
    }

    // Danh sách package sau khi gọi API get thành công.
    private(set) var listPackage: [Package] = [] {
        didSet { onStateChange?() }
    }

    // MARK: - Dependencies

    // Service lấy danh sách package.
    private let packageService: PackageService

    // Service gửi form booking theo package id.
    private let submitPackageService: SubmitPackageService

    // MARK: - Init

    // Inject service để ViewModel gọi API.
    init(
        packageService: PackageService = PackageService(),
        submitPackageService: SubmitPackageService = SubmitPackageService()
    ) {
        self.packageService = packageService
        self.submitPackageService = submitPackageService
    }

    // MARK: - Actions

    // Gọi API lấy package và lưu data vào listPackage.
    func getPackage() async {
        isLoading = true
        errMess = nil

        do {
            listPackage = try await packageService.API_Package()
            //print("✅ Package count: \(listPackage.count)")
        } catch {
            errMess = error.localizedDescription
            print("❌ BookingVM error: \(error)")
        }

        isLoading = false
    }

    // Gửi form booking kèm package id lên API.
    func submitPackage(packageId: Int, booking: formBooking) async -> Bool {
        isLoading = true
        errMess = nil

        do {
            try await submitPackageService.API_SubmitPackage(packageId: packageId, req: booking)
            isLoading = false
            return true
        } catch {
            errMess = error.localizedDescription
            print("❌ Submit booking error: \(error)")
            isLoading = false
            return false
        }
    }
}
