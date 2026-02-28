import Foundation

final class LandingVM {

    // MARK: - Auth State
    var isLoggedIn: Bool {
        return UserDefaultsStorage.shared.getEmail() != nil
    }

    // MARK: - UI Data
    var emailText: String {
        guard let email = UserDefaultsStorage.shared.getEmail() else {
            return ""
        }
        return "Hi,\n\(email)"
    }
    
    // MARK: - Logout
    func logout() {
        KeychainStorage.shared.deleteToken()
        UserDefaultsStorage.shared.deleteEmail()
    }
}
