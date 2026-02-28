//
//  APIRegister.swift
//  BookingPhoto
//
//  Created by Bảo Toàn on 6/1/26.
//

import Foundation

// MARK: - SignUp Service
/// Service gọi API đăng ký: sendOTP + signUp
final class SignUpService {
    
    // MARK: - Send OTP
    /// Gửi OTP qua email để xác thực đăng ký
    func API_SendOTP(email: String) async throws {
        var components = URLComponents(string: "http://localhost:8080/auth/send-otp")
        components?.queryItems = [
            URLQueryItem(name: "email", value: email)
        ]
        
        guard let url = components?.url else {
            throw URLError(.badURL)
        }
        
        var urlRequest = URLRequest(url: url)
        urlRequest.httpMethod = "POST"
        
        let (data, response) = try await URLSession.shared.data(for: urlRequest)
        
        guard let httpResponse = response as? HTTPURLResponse else {
            throw URLError(.badServerResponse)
        }
        
        print("🌐 API SendOTP Status: \(httpResponse.statusCode)")
        
        guard 200...299 ~= httpResponse.statusCode else {
            print("❌ API Error: \(String(data: data, encoding: .utf8) ?? "No Data")")
            throw URLError(.badServerResponse)
        }
    }
    
    // MARK: - Sign Up
    /// Đăng ký tài khoản mới với email, password và OTP
    func API_SignUp(req: SignUpReqOTP) async throws {
        
        guard let url = URL(string: "http://localhost:8080/auth/register") else {
            throw URLError(.badURL)
        }
        
        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        request.httpBody = try JSONEncoder().encode(req)
        
        let (data, response) = try await URLSession.shared.data(for: request)
        
        guard let httpResponse = response as? HTTPURLResponse else {
            throw URLError(.badServerResponse)
        }
        
        print("🌐 API SignUp Status: \(httpResponse.statusCode)")
        
        guard 200...299 ~= httpResponse.statusCode else {
            print("❌ API Error: \(String(data: data, encoding: .utf8) ?? "No Data")")
            throw URLError(.badServerResponse)
        }
    }
}
