import Foundation

// MARK: - Login ViewModel (UIKit)
/// ViewModel cho Login - quản lý logic login, không phụ thuộc SwiftUI
final class LoginViewModel {
    
    // được gọi lại khi state thay đổi
    var onStateChange: (() -> Void)?
    
    /// Trạng thái login
    private(set) var isLoggedIn: Bool = false{
        didSet{onStateChange?()}
    }
    
    /// Thông báo lỗi (nil = không có lỗi)
    private(set) var errorMessage: String? {
        didSet{onStateChange?()}
    }
    
    /// Trạng thái loading
    var isLoading: Bool = false {
        didSet{onStateChange?()}
    }
    
    // MARK: - Dependencies
    
    /// Login service (inject qua protocol - dễ thay đổi, dễ test)
    private let loginService : LoginService
    private let keychainStorage = KeychainStorage.shared
    private let userDefaultsStorage = UserDefaultsStorage.shared
    
    // MARK: - Init
    
    init(loginService: LoginService) {
        self.loginService = loginService
        checkLoginStatus()
    }
    
    // MARK: - Login
    /// Gọi API login qua loginService, lưu token + email nếu thành công
    func login(email: String, password: String) async {
        isLoading = true
        errorMessage = nil
        
        do {
            // 1. Tạo request từ Interface
            let request = LoginRequest(email: email, password: password)
            
            // 2. Gọi API qua service (protocol)
            let response = try await loginService.API_SignIn(req: request)
            
            // 3. Lưu token vào Keychain
            let tokenSaved = keychainStorage.setToken(response.token)
            
            // 4. Lưu email vào UserDefaults
            userDefaultsStorage.setEmail(response.email)
            
            if tokenSaved {
                isLoggedIn = true
                errorMessage = nil
                print("✅ Login thành công! Token và email đã được lưu.")
            } else {
                errorMessage = "Không thể lưu token vào Keychain"
                print("❌ Lỗi: Không thể lưu token vào Keychain")
            }
            
        } catch {
            errorMessage = error.localizedDescription
            isLoggedIn = false
            print("Login failed: \(error.localizedDescription)")
        }
        
        isLoading = false
    }
    
    // MARK: - Check Login Status
    /// Kiểm tra trạng thái đăng nhập từ Keychain và UserDefaults
    func checkLoginStatus() {
        if let savedToken = keychainStorage.getToken(),
           let savedEmail = userDefaultsStorage.getEmail() {
            isLoggedIn = true
            print("User đã đăng nhập: \(savedEmail)")
        } else {
            isLoggedIn = false
            print("User chưa đăng nhập")
        }
    }
    
    // MARK: - Logout
    func logout() {
        keychainStorage.deleteToken()
        userDefaultsStorage.deleteEmail()
        isLoggedIn = false
        errorMessage = nil
        print("Đã đăng xuất thành công")
    }
    
    // MARK: - Get Saved Credentials
    /// Lấy thông tin đã lưu từ Keychain và UserDefaults
    func getSavedCredentials() -> (token: String?, email: String?) {
        let savedToken = keychainStorage.getToken()
        let savedEmail = userDefaultsStorage.getEmail()
        return (savedToken, savedEmail)
    }
}
