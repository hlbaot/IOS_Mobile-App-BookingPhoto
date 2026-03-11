import Foundation

final class LandingVM {

    var isLoggedIn: Bool {
        return KeychainStorage.shared.getToken() != nil
    }

    var emailText: String {
        guard let email = UserDefaultsStorage.shared.getEmail() else {
            return ""
        }
        return "Hi,\n\(email)"
    }
    
    func logout() {
        KeychainStorage.shared.deleteToken()
        UserDefaultsStorage.shared.deleteEmail()
    }
}
