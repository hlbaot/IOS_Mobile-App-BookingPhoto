import Foundation

// MARK: - Login ViewModel (UIKit)
/// ViewModel cho Login - quản lý logic login, không phụ thuộc SwiftUI
final class LoginViewModel {

    // MARK: - State

    // Callback để UI bind và render lại khi state đổi.
    var onStateChange: (() -> Void)?

    // Trạng thái đã đăng nhập hay chưa.
    private(set) var isLoggedIn: Bool = false {
        didSet { onStateChange?() }
    }

    // Lưu lỗi để UI hiện alert hoặc label.
    private(set) var errorMessage: String? {
        didSet { onStateChange?() }
    }

    // Loading khi đang gọi API login.
    private(set) var isLoading: Bool = false {
        didSet { onStateChange?() }
    }

    // MARK: - Dependencies

    // Service gọi API login.
    private let loginService: LoginService

    // Storage local để lưu token và email.
    private let keychainStorage = KeychainStorage.shared
    private let userDefaultsStorage = UserDefaultsStorage.shared

    // MARK: - Init

    // Inject service và kiểm tra trạng thái login đã lưu.
    init(loginService: LoginService) {
        self.loginService = loginService
        checkLoginStatus()
    }

    // MARK: - Actions

    // Gọi API login và lưu token/email nếu thành công.
    func login(email: String, password: String) async {
        isLoading = true
        errorMessage = nil

        do {
            // Tạo body request từ dữ liệu form.
            let request = LoginRequest(email: email, password: password)

            // Gọi API login.
            let response = try await loginService.API_SignIn(req: request)

            // Lưu token vào Keychain.
            let tokenSaved = keychainStorage.setToken(response.token)

            // Lưu email vào UserDefaults.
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

    // Kiểm tra token/email đã lưu để biết user còn login không.
    func checkLoginStatus() {
        if keychainStorage.getToken() != nil,
           let savedEmail = userDefaultsStorage.getEmail() {
            isLoggedIn = true
            print("User đã đăng nhập: \(savedEmail)")
        } else {
            isLoggedIn = false
            print("User chưa đăng nhập")
        }
    }

    // Xóa dữ liệu local và reset state logout.
    func logout() {
        keychainStorage.deleteToken()
        userDefaultsStorage.deleteEmail()
        isLoggedIn = false
        errorMessage = nil
        print("Đã đăng xuất thành công")
    }

    // Trả lại token/email đã lưu để nơi khác đọc.
    func getSavedCredentials() -> (token: String?, email: String?) {
        let savedToken = keychainStorage.getToken()
        let savedEmail = userDefaultsStorage.getEmail()
        return (savedToken, savedEmail)
    }
}
