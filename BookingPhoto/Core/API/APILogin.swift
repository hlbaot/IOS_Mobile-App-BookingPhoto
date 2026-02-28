//
//  APILogin.swift
//  BookingPhoto
//
//  Created by Bảo Toàn on 6/1/26.
//

import Foundation

// MARK: - API Error
/// Struct để parse lỗi từ server (dạng { "message": "..." })
struct APIErrorResponse: Decodable {
    let message: String?
}

/// Custom error để truyền message lỗi từ server
struct APIError: LocalizedError {
    let message: String
    var errorDescription: String? { message }
}

// MARK: - Login Service
/// Implement LoginServiceProtocol - gọi API login thực tế
final class LoginService {
    
    func API_SignIn(req: LoginRequest) async throws -> LoginResponse {
        
        guard let url = URL(string: "http://localhost:8080/auth/login") else {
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
        
        print("🌐 API Status Login: \(httpResponse.statusCode)")
        
        guard 200...299 ~= httpResponse.statusCode else {
            // Parse message lỗi từ server
            if let errorResponse = try? JSONDecoder().decode(APIErrorResponse.self, from: data),
               let message = errorResponse.message {
                print("❌ API Error: \(message)")
                throw APIError(message: message)
            }
            throw APIError(message: String(data: data, encoding: .utf8) ?? "Err Email or Password")
        }
        
        return try JSONDecoder().decode(LoginResponse.self, from: data)
    }
}
