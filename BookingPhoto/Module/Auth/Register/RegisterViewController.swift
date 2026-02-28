import UIKit
import Toast
import SwiftMessages

class RegisterViewController: UIViewController {
    
    // =====================================================
    // MARK: - VIEW MODEL
    // =====================================================
    
    private let registerVM = RegisterViewModel(signUpService: SignUpService())
    
    // =====================================================
    // MARK: - GIAO DIỆN
    // =====================================================

    private let backgroundSignUp: UIImageView = {
        let img = UIImageView()
        img.image = UIImage(named: "imgAuth2")
        img.contentMode = .scaleAspectFill
        img.translatesAutoresizingMaskIntoConstraints = false
        return img
    }()

    private let textTittle: UILabel = {
        let label = UILabel()
        label.text = "Welcome,\nSign Up"
        label.numberOfLines = 0
        label.font = .systemFont(ofSize: 34, weight: .bold)
        label.textColor = .white
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()

    private let container: UIView = {
        let v = UIView()
        v.layer.cornerRadius = 40
        v.layer.maskedCorners = [.layerMinXMinYCorner, .layerMaxXMinYCorner]
        v.clipsToBounds = true
        v.translatesAutoresizingMaskIntoConstraints = false
        return v
    }()

    private let gradientLayer: CAGradientLayer = {
        let l = CAGradientLayer()
        l.colors = [
            UIColor.black.cgColor,
            UIColor.darkGray.cgColor,
            UIColor.black.cgColor
        ]
        l.startPoint = CGPoint(x: 0, y: 0)
        l.endPoint = CGPoint(x: 1, y: 1)
        return l
    }()

    // =====================================================
    // MARK: - FORM ĐĂNG KÝ
    // =====================================================

    private let textEmail: UILabel = {
        let label = UILabel()
        label.text = "Email"
        label.textColor = .white
        label.font = .systemFont(ofSize: 18, weight: .medium)
        return label
    }()

    private let inputEmail: UITextField = {
        let tf = UITextField()
        tf.placeholder = "Enter your email"
        tf.borderStyle = .roundedRect
        tf.keyboardType = .emailAddress
        tf.autocapitalizationType = .none
        tf.textContentType = .none
        return tf
    }()
    
    private let errorEmail: UILabel = {
        let label = UILabel()
        label.text = ""
        label.textColor = .systemRed
        label.font = .systemFont(ofSize: 12, weight: .regular)
        label.numberOfLines = 0
        label.isHidden = true
        return label
    }()

    private let textPass: UILabel = {
        let label = UILabel()
        label.text = "Password"
        label.textColor = .white
        label.font = .systemFont(ofSize: 18, weight: .medium)
        return label
    }()

    private let inputPass: UITextField = {
        let tf = UITextField()
        tf.placeholder = "Enter your password"
        tf.isSecureTextEntry = true
        tf.textContentType = .password
        tf.borderStyle = .roundedRect
        tf.textContentType = .oneTimeCode
        return tf
    }()
    
    private let errorPass: UILabel = {
        let label = UILabel()
        label.text = ""
        label.textColor = .systemRed
        label.font = .systemFont(ofSize: 12, weight: .regular)
        label.numberOfLines = 0
        label.isHidden = true
        return label
    }()

    private let textConfirmPass: UILabel = {
        let label = UILabel()
        label.text = "Confirm Password"
        label.textColor = .white
        label.font = .systemFont(ofSize: 18, weight: .medium)
        return label
    }()

    private let inputConfirmPass: UITextField = {
        let tf = UITextField()
        tf.placeholder = "Re-enter your password"
        tf.isSecureTextEntry = true
        tf.borderStyle = .roundedRect
        tf.textContentType = .none
        return tf
    }()
    
    private let errorConfirmPass: UILabel = {
        let label = UILabel()
        label.text = ""
        label.textColor = .systemRed
        label.font = .systemFont(ofSize: 12, weight: .regular)
        label.numberOfLines = 0
        label.isHidden = true
        return label
    }()

    private let registerButton: UIButton = {
        let btn = UIButton(type: .system)
        btn.setTitle("Register", for: .normal)
        btn.backgroundColor = .systemGreen
        btn.setTitleColor(.white, for: .normal)
        btn.layer.cornerRadius = 10
        return btn
    }()

    private var containerHeightConstraint: NSLayoutConstraint!
    private var containerBottomConstraint: NSLayoutConstraint!

    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        setupActions()
    }

   
    private func setupUI() {
        view.backgroundColor = .black
        addSubviews()
        setupBackground()
        setupTitle()
        setupContainer()
        //setupOTPModal()
    }

    // Thêm các view con
    private func addSubviews() {
        view.addSubview(backgroundSignUp)
        view.sendSubviewToBack(backgroundSignUp)
        view.addSubview(textTittle)
        view.addSubview(container)
    }
    
    // Cài đặt ảnh nền
    private func setupBackground() {
        NSLayoutConstraint.activate([
            backgroundSignUp.topAnchor.constraint(equalTo: view.topAnchor),
            backgroundSignUp.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            backgroundSignUp.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            backgroundSignUp.bottomAnchor.constraint(equalTo: view.bottomAnchor)
        ])
    }
    
    // Cài đặt tiêu đề
    private func setupTitle() {
        NSLayoutConstraint.activate([
            textTittle.leadingAnchor.constraint(
                equalTo: view.safeAreaLayoutGuide.leadingAnchor,
                constant: 16
            ),
            textTittle.topAnchor.constraint(
                equalTo: view.safeAreaLayoutGuide.topAnchor,
                constant: 28
            )
        ])
    }
    
    // Cài đặt container form
    private func setupContainer() {
        // Thêm gradient
        container.layer.insertSublayer(gradientLayer, at: 0)
        
        // Nhóm Email
        let emailGroup = UIStackView(arrangedSubviews: [
            textEmail,
            inputEmail,
            errorEmail
        ])
        emailGroup.axis = .vertical
        emailGroup.alignment = .leading
        emailGroup.spacing = 6

        // Nhóm Password
        let passGroup = UIStackView(arrangedSubviews: [
            textPass,
            inputPass,
            errorPass
        ])
        passGroup.axis = .vertical
        passGroup.alignment = .leading
        passGroup.spacing = 6

        // Nhóm Confirm Password
        let confirmPassGroup = UIStackView(arrangedSubviews: [
            textConfirmPass,
            inputConfirmPass,
            errorConfirmPass
        ])
        confirmPassGroup.axis = .vertical
        confirmPassGroup.alignment = .leading
        confirmPassGroup.spacing = 6

        // Stack chính
        let containerStack = UIStackView(arrangedSubviews: [
            emailGroup,
            passGroup,
            confirmPassGroup,
            registerButton
        ])
        containerStack.axis = .vertical
        containerStack.spacing = 16
        containerStack.alignment = .center
        containerStack.translatesAutoresizingMaskIntoConstraints = false

        container.addSubview(containerStack)

        // Chiều rộng input + button
        [inputEmail, inputPass, inputConfirmPass, registerButton].forEach {
            $0.translatesAutoresizingMaskIntoConstraints = false
            $0.widthAnchor.constraint(equalTo: container.widthAnchor, multiplier: 0.85).isActive = true
            $0.heightAnchor.constraint(equalToConstant: 44).isActive = true
        }
        
        // Chiều rộng error label
        [errorEmail, errorPass, errorConfirmPass].forEach {
            $0.translatesAutoresizingMaskIntoConstraints = false
            $0.widthAnchor.constraint(equalTo: container.widthAnchor, multiplier: 0.85).isActive = true
        }

        // Constraint container
        containerHeightConstraint = container.heightAnchor.constraint(equalToConstant: 600)
        containerHeightConstraint.isActive = true

        containerBottomConstraint = container.bottomAnchor.constraint(
            equalTo: view.bottomAnchor,
            constant: 600
        )
        containerBottomConstraint.isActive = true
        
        NSLayoutConstraint.activate([
            container.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            container.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            
            containerStack.centerXAnchor.constraint(equalTo: container.centerXAnchor),
            containerStack.centerYAnchor.constraint(equalTo: container.centerYAnchor)
        ])
        
        view.layoutIfNeeded()

        // Hiệu ứng container trượt lên
        containerBottomConstraint.constant = 0
        UIView.animate(
            withDuration: 0.5,
            delay: 0,
            usingSpringWithDamping: 0.7,
            initialSpringVelocity: 0,
            options: .curveEaseInOut
        ) {
            self.view.layoutIfNeeded()
        }
    }

    // =====================================================
    // MARK: - XỬ LÝ SỰ KIỆN
    // =====================================================
    
    private func setupActions() {
        registerButton.addTarget(self, action: #selector(handleRegister), for: .touchUpInside)
    }
    
    @objc private func handleRegister() {
        // Ẩn tất cả lỗi
        hideAllErrors()
        
        // Kiểm tra form
        guard validateForm() else { return }
        
        guard let email = inputEmail.text else { return }
        
        // Tắt nút trong lúc gọi API
        registerButton.isEnabled = false
        registerButton.setTitle("Đang gửi OTP...", for: .normal)
        
        // Gọi API sendOTP
        Task {
            await registerVM.sendOTP(email: email)
            
            registerButton.isEnabled = true
            registerButton.setTitle("Register", for: .normal)
            
            if registerVM.isOTPSent {
                // Gửi OTP thành công -> hiện popup nhập OTP
                showOTPModal()
            } else {
                // Gửi OTP thất bại
                showError(for: errorEmail, message: registerVM.errorMessage ?? "Không thể gửi OTP")
            }
        }
    }
    
    // =====================================================
    // MARK: - POPUP OTP (SwiftMessages)
    // =====================================================
    
    private func showOTPModal() {
        let otpView = OTPModal()
        
        // Cấu hình SwiftMessages
        var config = SwiftMessages.Config()
        config.presentationStyle = .center
        config.presentationContext = .window(windowLevel: .normal)
        config.duration = .forever // không tự tắt
        config.dimMode = .blur(style: .dark, alpha: 0.8, interactive: false)
        config.interactiveHide = false // không cho vuốt tắt
        config.keyboardTrackingView = KeyboardTrackingView()
        
        // Callback khi bấm Send
        otpView.onSendOTP = { [weak self] (otp: String) in
            self?.handleSignUpWithOTP(otp: otp, otpView: otpView)
        }
        
        SwiftMessages.show(config: config, view: otpView)
    }
    
    // Gọi API đăng ký khi nhận OTP
    private func handleSignUpWithOTP(otp: String, otpView: OTPModal) {
        guard let email = inputEmail.text,
              let password = inputPass.text else { return }
        
        // Hiện loading
        otpView.setLoading(loading: true)
        
        Task {
            await registerVM.signUp(email: email, password: password, otp: otp)
            
            otpView.setLoading(loading: false)
            
            if registerVM.isRegistered {
                // Đăng ký thành công → đóng popup + quay về Auth
                SwiftMessages.hide()
                view.makeToast("Đăng ký thành công!", position: .top)
                try? await Task.sleep(nanoseconds: 1_500_000_000)
                navigationController?.popViewController(animated: true)
            } else {
                // Đăng ký thất bại → hiện lỗi trên popup
                otpView.showError(registerVM.errorMessage ?? "Đăng ký thất bại")
            }
        }
    }
    
    // =====================================================
    // MARK: - KIỂM TRA FORM
    // =====================================================
    
    private func validateForm() -> Bool {
        var isValid = true
        
        let email = inputEmail.text ?? ""
        let password = inputPass.text ?? ""
        let confirmPassword = inputConfirmPass.text ?? ""
        
        // --- 1. Kiểm tra Email ---
        if email.isEmpty {
            showError(for: errorEmail, message: "Vui lòng nhập email")
            isValid = false
        } else if !isValidEmail(email) {
            showError(for: errorEmail, message: "Email không hợp lệ")
            isValid = false
        }
        
        // --- 2. Kiểm tra Password ---
        if password.isEmpty {
            showError(for: errorPass, message: "Vui lòng nhập mật khẩu")
            isValid = false
        } else if password.count < 6 {
            showError(for: errorPass, message: "Mật khẩu phải từ 6 ký tự")
            isValid = false
        }
        
        // --- 3. Kiểm tra Confirm Password ---
        if confirmPassword.isEmpty {
            showError(for: errorConfirmPass, message: "Vui lòng xác nhận mật khẩu")
            isValid = false
        } else if password != confirmPassword {
            showError(for: errorConfirmPass, message: "Mật khẩu không khớp")
            isValid = false
        }
        
        return isValid
    }
    
    // Kiểm tra định dạng email
    private func isValidEmail(_ email: String) -> Bool {
        let emailRegex = "[A-Z0-9a-z._%+-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,64}"
        let emailPredicate = NSPredicate(format: "SELF MATCHES %@", emailRegex)
        return emailPredicate.evaluate(with: email)
    }
    
    // Hiện lỗi
    private func showError(for label: UILabel, message: String) {
        label.text = message
        label.isHidden = false
    }
    
    // Ẩn tất cả lỗi
    private func hideAllErrors() {
        errorEmail.isHidden = true
        errorPass.isHidden = true
        errorConfirmPass.isHidden = true
    }

    // =====================================================
    // MARK: - XỬ LÝ XOAY MÀN HÌNH
    // =====================================================

    override func viewWillTransition(
        to size: CGSize,
        with coordinator: UIViewControllerTransitionCoordinator
    ) {
        super.viewWillTransition(to: size, with: coordinator)

        coordinator.animate(alongsideTransition: { _ in
            self.containerHeightConstraint.constant =
                size.width > size.height ? 280 : 600
            self.view.layoutIfNeeded()
        })
    }

    // =====================================================
    // MARK: - CẬP NHẬT GRADIENT
    // =====================================================

    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        gradientLayer.frame = container.bounds
    }
}

