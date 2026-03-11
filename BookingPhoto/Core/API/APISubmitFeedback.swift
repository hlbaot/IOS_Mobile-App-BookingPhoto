

import Foundation

final class SubmitFeedBackService {
    func API_SubmitFeedback(req: formFeedback) async throws {
        guard let url = URL(string: "http://localhost:8080/ratings/create") else {
            throw URLError(.badURL)
        }
        
        var request = URLRequest(url: url)
        let token = KeychainStorage.shared.getToken()
        request.httpMethod = "POST"
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        request.setValue("Bearer \(token ?? "")", forHTTPHeaderField: "Authorization")
        request.httpBody = try JSONEncoder().encode(req)

        let (data, response) = try await URLSession.shared.data(for: request)

        guard let httpResponse = response as? HTTPURLResponse else {
            throw URLError(.badServerResponse)
        }

        print("API Status Submit feedback: \(httpResponse.statusCode)")

        guard 200...299 ~= httpResponse.statusCode else {
            if let errorResponse = try? JSONDecoder().decode(APIErrorResponse.self, from: data),
               let message = errorResponse.message {
                throw APIError(message: message)
            }

            throw APIError(message: String(data: data, encoding: .utf8) ?? "Err Submit booking")
        }
    }
}
