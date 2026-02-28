import Foundation
import Security

final class KeychainStorage {
    static let shared = KeychainStorage() //Singleton: toàn app dùng 1 instance duy nhất.
    
    private init() {} //bắt buộc phải có .share()
    
    /// Lưu token vào Keychain
    @discardableResult // giúp bỏ qua cảnh báo khi gọi mà không dùng (dùng cho những func có return)
    func setToken(_ token: String, forKey key: String = "authToken") -> Bool {
        guard let data = token.data(using: .utf8) else { return false }
        
        let query: [String: Any] = [
            kSecClass as String: kSecClassGenericPassword,
            kSecAttrAccount as String: key,
            kSecValueData as String: data,
            kSecAttrAccessible as String: kSecAttrAccessibleWhenUnlocked
        ]
        
        SecItemDelete(query as CFDictionary) // Xóa token cũ nếu có
        return SecItemAdd(query as CFDictionary, nil) == errSecSuccess
    }
    
    /// Lấy token từ Keychain
    @discardableResult
    func getToken(forKey key: String = "authToken") -> String? {
        let query: [String: Any] = [
            kSecClass as String: kSecClassGenericPassword,
            kSecAttrAccount as String: key,
            kSecReturnData as String: true,
            kSecMatchLimit as String: kSecMatchLimitOne
        ]
        
        var result: AnyObject?
        guard SecItemCopyMatching(query as CFDictionary, &result) == errSecSuccess,
              let data = result as? Data,
              let token = String(data: data, encoding: .utf8) else { return nil }
        
        return token
    }
    
  
    /// Xóa token khỏi Keychain
    func deleteToken(forKey key: String = "authToken") {
        let query: [String: Any] = [
            kSecClass as String: kSecClassGenericPassword,
            kSecAttrAccount as String: key
        ]
        SecItemDelete(query as CFDictionary)
    }
    
//    @discardableResult
//    //check token
//    func checkToken() -> Bool {
//        return getToken() != nil
//    }
}
