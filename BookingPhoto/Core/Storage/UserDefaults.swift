import Foundation
import Security

/// Helper class để quản lý UserDefaults
final class UserDefaultsStorage {
    static let shared = UserDefaultsStorage()
    
    private let defaults = UserDefaults.standard
    
    private enum Keys {
        static let userEmail = "userEmail"
    }
    
    private init() {}
    
    //lưu emai
    func setEmail(_ email: String) {
        defaults.set(email, forKey: Keys.userEmail)
        defaults.synchronize()
    }
    
    //lấy email
    @discardableResult
    func getEmail() -> String? {
        return defaults.string(forKey: Keys.userEmail)
    }
    
    // xoá email
    func deleteEmail() {
        defaults.removeObject(forKey: Keys.userEmail)
        defaults.synchronize()
    }
    
    // kiểm tra email
//    func checkEmail() -> Bool {
//        return getEmail() != nil
//    }
}
