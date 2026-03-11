
import Foundation

final class RegisterViewModel {


    // Callback để UI bind và cập nhật lại state.
    var onStateChange: (() -> Void)?

    // Đã gửi OTP thành công hay chưa.
    private(set) var isOTPSent: Bool = false {
        didSet { onStateChange?() }
    }

    // Đã đăng ký thành công hay chưa.
    private(set) var isRegistered: Bool = false {
        didSet { onStateChange?() }
    }

    // Lưu lỗi để UI hiện thông báo.
    private(set) var errorMessage: String? {
        didSet { onStateChange?() }
    }

    // Loading khi đang gửi OTP hoặc đăng ký.
    private(set) var isLoading: Bool = false {
        didSet { onStateChange?() }
    }


    // Service gọi API send OTP và sign up.
    private let signUpService: SignUpService


    // Inject service từ ngoài vào ViewModel.
    init(signUpService: SignUpService) {
        self.signUpService = signUpService
    }

    // Gửi OTP qua email.
    func sendOTP(email: String) async {
        isLoading = true
        errorMessage = nil

        do {
            try await signUpService.API_SendOTP(email: email)
            isOTPSent = true
            print("✅ OTP đã gửi thành công đến \(email)")
        } catch {
            errorMessage = error.localizedDescription
            isOTPSent = false
            print("❌ Gửi OTP thất bại: \(error.localizedDescription)")
        }

        isLoading = false
    }

    // Đăng ký tài khoản bằng email, password và OTP.
    func signUp(email: String, password: String, otp: String) async {
        isLoading = true
        errorMessage = nil

        do {
            let request = SignUpReqOTP(email: email, password: password, otp: otp)
            try await signUpService.API_SignUp(req: request)
            isRegistered = true
            print("✅ Đăng ký thành công!")
        } catch {
            errorMessage = error.localizedDescription
            isRegistered = false
            print("❌ Đăng ký thất bại: \(error.localizedDescription)")
        }

        isLoading = false
    }
}
