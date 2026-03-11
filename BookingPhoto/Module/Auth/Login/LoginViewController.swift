import UIKit
import Toast

class LoginViewController: UIViewController {
    
    private let loginVM = LoginViewModel(loginService: LoginService())
    
    // Ảnh nền của màn login.
    private let backgroundSignIn: UIImageView = {
        let img = UIImageView()
        img.image = UIImage(named: "imgAuth2")
        img.contentMode = .scaleAspectFill
        img.translatesAutoresizingMaskIntoConstraints = false
        return img
    }()

    // Tiêu đề ở đầu màn hình.
    private let textTittle: UILabel = {
        let label = UILabel()
        label.text = "Hello,\nSign In"
        label.numberOfLines = 0
        label.font = .systemFont(ofSize: 34, weight: .bold)
        label.textColor = .white
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()

    // Khối chứa form ở nửa dưới màn hình.
    private let container: UIView = {
        let v = UIView()
        v.layer.cornerRadius = 40
        v.layer.maskedCorners = [.layerMinXMinYCorner, .layerMaxXMinYCorner]
        v.clipsToBounds = true
        v.translatesAutoresizingMaskIntoConstraints = false
        return v
    }()

    // Gradient nền của khối form.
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

    // Label Email.
    private let textEmail: UILabel = {
        let label = UILabel()
        label.text = "Email"
        label.textColor = .white
        label.font = .systemFont(ofSize: 18, weight: .medium)
        return label
    }()

    // Ô nhập email.
    private let inputEmail: UITextField = {
        let tf = UITextField()
        tf.placeholder = "Enter your email"
        tf.borderStyle = .roundedRect
        tf.keyboardType = .emailAddress
        tf.autocapitalizationType = .none
        return tf
    }()
    
    // Label báo lỗi email.
    private let errorEmail: UILabel = {
        let label = UILabel()
        label.text = ""
        label.textColor = .systemRed
        label.font = .systemFont(ofSize: 12, weight: .regular)
        label.numberOfLines = 0
        label.isHidden = true
        return label
    }()

    // Label Password.
    private let textPass: UILabel = {
        let label = UILabel()
        label.text = "Password"
        label.textColor = .white
        label.font = .systemFont(ofSize: 18, weight: .medium)
        return label
    }()

    // Ô nhập password.
    private let inputPass: UITextField = {
        let tf = UITextField()
        tf.placeholder = "Enter your password"
        tf.isSecureTextEntry = true
        tf.borderStyle = .roundedRect
        return tf
    }()
    
    // Label báo lỗi password.
    private let errorPass: UILabel = {
        let label = UILabel()
        label.text = ""
        label.textColor = .systemRed
        label.font = .systemFont(ofSize: 12, weight: .regular)
        label.numberOfLines = 0
        label.isHidden = true
        return label
    }()

    // Nút submit login.
    private let loginButton: UIButton = {
        let btn = UIButton(type: .system)
        btn.setTitle("Login", for: .normal)
        btn.backgroundColor = .systemBlue
        btn.setTitleColor(.white, for: .normal)
        btn.layer.cornerRadius = 10
        return btn
    }()

    // Constraint để animate và đổi layout khi xoay màn hình.
    private var containerHeightConstraint: NSLayoutConstraint!
    private var containerBottomConstraint: NSLayoutConstraint!


    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        setupActions()
    }


    // Setup tổng UI của màn login.
    private func setupUI() {
        view.backgroundColor = .black
        addSubviews()
        setupBackground()
        setupTitle()
        formLogin()
    }

    // Add các view gốc vào màn hình.
    private func addSubviews() {
        view.addSubview(backgroundSignIn)
        view.sendSubviewToBack(backgroundSignIn)
        view.addSubview(textTittle)
        view.addSubview(container)
    }
    
    // Layout cho ảnh nền.
    private func setupBackground() {
        NSLayoutConstraint.activate([
            backgroundSignIn.topAnchor.constraint(equalTo: view.topAnchor),
            backgroundSignIn.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            backgroundSignIn.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            backgroundSignIn.bottomAnchor.constraint(equalTo: view.bottomAnchor)
        ])
    }
    
    // Layout cho tiêu đề.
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
    
    // Tạo form login và layout cho form.
    private func formLogin() {
        // Add gradient layer
        container.layer.insertSublayer(gradientLayer, at: 0)

        // Style input/button trước khi add vào form.
        styleInput(inputEmail)
        styleInput(inputPass)
        styleButton(loginButton)

        // Card chứa form cho bố cục gọn hơn.
        let formCard = UIView()
        formCard.backgroundColor = UIColor.white.withAlphaComponent(0.08)
        formCard.layer.cornerRadius = 20
        formCard.layer.borderWidth = 1
        formCard.layer.borderColor = UIColor.white.withAlphaComponent(0.15).cgColor
        formCard.translatesAutoresizingMaskIntoConstraints = false
        container.addSubview(formCard)

        // ===== Email Group =====
        let emailGroup = UIStackView(arrangedSubviews: [textEmail, inputEmail, errorEmail])
        emailGroup.axis = .vertical
        emailGroup.alignment = .fill
        emailGroup.spacing = 8

        // ===== Password Group =====
        let passGroup = UIStackView(arrangedSubviews: [textPass, inputPass, errorPass])
        passGroup.axis = .vertical
        passGroup.alignment = .fill
        passGroup.spacing = 8

        // ===== MAIN STACK =====
        let containerStack = UIStackView(arrangedSubviews: [emailGroup, passGroup, loginButton])
        containerStack.axis = .vertical
        containerStack.spacing = 22
        containerStack.alignment = .fill
        containerStack.translatesAutoresizingMaskIntoConstraints = false
        formCard.addSubview(containerStack)

        [inputEmail, inputPass, loginButton].forEach {
            $0.translatesAutoresizingMaskIntoConstraints = false
            $0.heightAnchor.constraint(equalToConstant: 50).isActive = true
        }

        // Container constraints
        containerHeightConstraint = container.heightAnchor.constraint(equalToConstant: 500)
        containerHeightConstraint.isActive = true

        containerBottomConstraint = container.bottomAnchor.constraint(
            equalTo: view.bottomAnchor,
            constant: 500
        )
        containerBottomConstraint.isActive = true
        
        NSLayoutConstraint.activate([
            container.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            container.trailingAnchor.constraint(equalTo: view.trailingAnchor),

            formCard.leadingAnchor.constraint(equalTo: container.leadingAnchor, constant: 20),
            formCard.trailingAnchor.constraint(equalTo: container.trailingAnchor, constant: -20),
            formCard.topAnchor.constraint(equalTo: container.topAnchor, constant: 36),
            formCard.bottomAnchor.constraint(lessThanOrEqualTo: container.bottomAnchor, constant: -36),

            containerStack.leadingAnchor.constraint(equalTo: formCard.leadingAnchor, constant: 18),
            containerStack.trailingAnchor.constraint(equalTo: formCard.trailingAnchor, constant: -18),
            containerStack.topAnchor.constraint(equalTo: formCard.topAnchor, constant: 18),
            containerStack.bottomAnchor.constraint(equalTo: formCard.bottomAnchor, constant: -18)
        ])
        
        view.layoutIfNeeded()

        // Animate container lên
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

    // Style chung cho các ô input.
    private func styleInput(_ textField: UITextField) {
        textField.backgroundColor = UIColor.white.withAlphaComponent(0.92)
        textField.textColor = .black
        textField.layer.cornerRadius = 10
        textField.layer.masksToBounds = true
        textField.leftView = UIView(frame: CGRect(x: 0, y: 0, width: 12, height: 1))
        textField.leftViewMode = .always
    }

    // Style chung cho nút chính.
    private func styleButton(_ button: UIButton) {
        button.backgroundColor = .systemBlue
        button.setTitleColor(.white, for: .normal)
        button.titleLabel?.font = .systemFont(ofSize: 17, weight: .semibold)
        button.layer.cornerRadius = 12
    }

    // Gắn sự kiện tap cho nút Login.
    private func setupActions() {
        loginButton.addTarget(self, action: #selector(handleLogin), for: .touchUpInside)
    }
    
    // Validate và gọi API login.
    @objc private func handleLogin() {
        // 1. Ẩn tất cả error messages
        hideAllErrors()
        
        // 2. Validate form
        guard validateForm() else {
            return
        }
        
        // 3. Lấy email và password từ ô input
        guard let email = inputEmail.text, let password = inputPass.text else {
            return
        }
        
        // 4. Disable button để tránh spam
        loginButton.isEnabled = false
        loginButton.setTitle("Đang đăng nhập...", for: .normal)
        
        // 5. Gọi API login qua ViewModel
        Task {
            await loginVM.login(email: email, password: password)
            
            // 6. Enable lại button
            loginButton.isEnabled = true
            loginButton.setTitle("Login", for: .normal)
            
            // 7. Kiểm tra kết quả từ ViewModel
            if loginVM.isLoggedIn {
                // Login thành công → quay về Landing (root)
                print("✅ Login thành công!")
                view.makeToast("Đăng nhập thành công!", position: .top)
                try? await Task.sleep(nanoseconds: 1_000_000_000)
                navigationController?.popToRootViewController(animated: true) // navigate k có nút back
            } else {
                // Login thất bại → hiển thị error từ ViewModel
                showError(for: errorPass, message: loginVM.errorMessage ?? "Đăng nhập thất bại")
            }
        }
    }
    
    // Kiểm tra dữ liệu nhập trước khi login.
    private func validateForm() -> Bool {
        var isValid = true
        
        let email = inputEmail.text ?? ""
        let password = inputPass.text ?? ""
        
        // --- 1. Validate Email ---
        if email.isEmpty {
            showError(for: errorEmail, message: "Vui lòng nhập email")
            isValid = false
        } else if !isValidEmail(email) {
            showError(for: errorEmail, message: "Email không hợp lệ")
            isValid = false
        }
        
        // --- 2. Validate Password ---
        if password.isEmpty {
            showError(for: errorPass, message: "Vui lòng nhập mật khẩu")
            isValid = false
        } else if password.count < 6 {
            showError(for: errorPass, message: "Mật khẩu phải từ 6 ký tự")
            isValid = false
        }
        
        return isValid
    }
    
    // Kiểm tra định dạng email.
    private func isValidEmail(_ email: String) -> Bool {
        let emailRegex = "[A-Z0-9a-z._%+-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,64}"
        let emailPredicate = NSPredicate(format: "SELF MATCHES %@", emailRegex)
        return emailPredicate.evaluate(with: email)
    }
    
    // Hiện lỗi tại label tương ứng.
    private func showError(for label: UILabel, message: String) {
        label.text = message
        label.isHidden = false
    }
    
    // Ẩn toàn bộ lỗi cũ.
    private func hideAllErrors() {
        errorEmail.isHidden = true
        errorPass.isHidden = true
    }

    // màn hình xoay ngang

    // Update layout khi xoay màn hình.
    override func viewWillTransition(
        to size: CGSize,
        with coordinator: UIViewControllerTransitionCoordinator
    ) {
        super.viewWillTransition(to: size, with: coordinator)

        coordinator.animate(alongsideTransition: { _ in
            self.containerHeightConstraint.constant =
                size.width > size.height ? 230 : 500
            self.view.layoutIfNeeded()
        })
    }

    // Cập nhật frame gradient sau khi layout xong.
    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        gradientLayer.frame = container.bounds
    }
}
