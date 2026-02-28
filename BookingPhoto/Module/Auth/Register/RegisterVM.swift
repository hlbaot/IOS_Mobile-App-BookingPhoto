//
//  RegisterVM.swift
//  BookingPhoto
//
//  Created by Bảo Toàn on 3/1/26.
//

import Foundation

// MARK: - Register ViewModel
/// ViewModel cho Register - quản lý logic sendOTP + signUp
final class RegisterViewModel {
    
    // MARK: - Properties
    
    /// Trạng thái đã gửi OTP chưa
    var isOTPSent: Bool = false
    
    /// Trạng thái đăng ký thành công
    var isRegistered: Bool = false
    
    /// Thông báo lỗi (nil = không có lỗi)
    var errorMessage: String?
    
    /// Trạng thái loading
    var isLoading: Bool = false
    
    // MARK: - Dependencies
    
    private let signUpService: SignUpService
    
    // MARK: - Init
    
    init(signUpService: SignUpService) {
        self.signUpService = signUpService
    }
    
    // MARK: - Send OTP
    /// Gửi OTP qua email
    func sendOTP(email: String) async {
        isLoading = true
        errorMessage = nil
        
        do {
            try await signUpService.API_SendOTP(email: email)
            isOTPSent = true
            print("✅ OTP đã gửi thành công đến \(email)")
        } catch {
            errorMessage = error.localizedDescription
            isOTPSent = false
            print("❌ Gửi OTP thất bại: \(error.localizedDescription)")
        }
        
        isLoading = false
    }
    
    // MARK: - Sign Up
    /// Đăng ký tài khoản với email, password và OTP
    func signUp(email: String, password: String, otp: String) async {
        isLoading = true
        errorMessage = nil
        
        do {
            let request = SignUpReqOTP(email: email, password: password, otp: otp)
            try await signUpService.API_SignUp(req: request)
            isRegistered = true
            print("✅ Đăng ký thành công!")
        } catch {
            errorMessage = error.localizedDescription
            isRegistered = false
            print("❌ Đăng ký thất bại: \(error.localizedDescription)")
        }
        
        isLoading = false
    }
}
