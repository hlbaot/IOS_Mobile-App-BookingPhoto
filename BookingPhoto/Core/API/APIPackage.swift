//
//  APIPackage.swift
//  BookingPhoto
//
//  Created by Bảo Toàn on 25/2/26.
//

import Foundation

// Service chịu trách nhiệm gọi API liên quan đến Package.
final class PackageService {
    // Hàm async ném lỗi nếu request thất bại hoặc decode thất bại.
    func API_Package() async throws -> [Package] {

        // Tạo URL endpoint lấy danh sách/gói package.
        guard let url = URL(string: "http://localhost:8080/packages") else {
            // Ném lỗi nếu URL không hợp lệ.
            throw URLError(.badURL)
        }

        // Khởi tạo URLRequest từ URL.
        var request = URLRequest(url: url)
        // Chỉ định HTTP method là GET (chỉ lấy dữ liệu).
        request.httpMethod = "GET"
        // Khai báo client mong muốn response JSON.
        request.setValue("application/json", forHTTPHeaderField: "Accept")

        // Gửi request bất đồng bộ, nhận data và res từ be
        let (data, response) = try await URLSession.shared.data(for: request)

        // phản hồi khi call api
        guard let httpResponse = response as? HTTPURLResponse else {
            throw URLError(.badServerResponse)
        }

        // In status code để debug khi chạy local.
        print("🌐 API Status Get Package: \(httpResponse.statusCode)")

        // Chỉ chấp nhận status code trong khoảng thành công 200...299.
        guard 200...299 ~= httpResponse.statusCode else {
            // Parse message lỗi từ body (nếu backend trả JSON dạng { "message": "..." }).
            if let errorResponse = try? JSONDecoder().decode(APIErrorResponse.self, from: data),
               let message = errorResponse.message {
                // Ném custom error để layer UI/ViewModel xử lý.
                throw APIError(message: message)
            }

            // Fallback: nếu không parse được JSON lỗi thì ném raw body dạng string.
            throw APIError(message: String(data: data, encoding: .utf8) ?? "Request failed")
        }

        // Debug raw JSON để kiểm tra key/kiểu dữ liệu backend trả về.
        print("📦 Raw Package JSON: \(String(data: data, encoding: .utf8) ?? "no body")")

        // Decode dữ liệu JSON thành model Package và trả về cho caller.
        return try JSONDecoder().decode([Package].self, from: data)
    }
}
