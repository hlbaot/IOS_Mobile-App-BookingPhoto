import UIKit
import Toast

class LoginViewController: UIViewController {
    
    // =====================================================
    // MARK: - VIEW MODEL
    // =====================================================
    
    private let loginVM = LoginViewModel(loginService: LoginService())
    
    // =====================================================
    // MARK: - UI COMPONENTS
    // =====================================================

    private let backgroundSignIn: UIImageView = {
        let img = UIImageView()
        img.image = UIImage(named: "imgAuth2")
        img.contentMode = .scaleAspectFill
        img.translatesAutoresizingMaskIntoConstraints = false
        return img
    }()

    private let textTittle: UILabel = {
        let label = UILabel()
        label.text = "Hello,\nSign In"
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
    // MARK: - FORM COMPONENTS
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
        tf.borderStyle = .roundedRect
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

    private let loginButton: UIButton = {
        let btn = UIButton(type: .system)
        btn.setTitle("Login", for: .normal)
        btn.backgroundColor = .systemBlue
        btn.setTitleColor(.white, for: .normal)
        btn.layer.cornerRadius = 10
        return btn
    }()

    // =====================================================
    // MARK: - CONSTRAINTS
    // =====================================================

    private var containerHeightConstraint: NSLayoutConstraint!
    private var containerBottomConstraint: NSLayoutConstraint!

    // =====================================================
    // MARK: - LIFE CYCLE
    // =====================================================

    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        setupActions()
    }

    // =====================================================
    // MARK: - SETUP UI
    // =====================================================

    private func setupUI() {
        view.backgroundColor = .black
        addSubviews()
        setupBackground()
        setupTitle()
        setupContainer()
    }

    // Add root views only
    private func addSubviews() {
        view.addSubview(backgroundSignIn)
        view.sendSubviewToBack(backgroundSignIn)
        view.addSubview(textTittle)
        view.addSubview(container)
    }
    
    // Setup background and its constraints
    private func setupBackground() {
        NSLayoutConstraint.activate([
            backgroundSignIn.topAnchor.constraint(equalTo: view.topAnchor),
            backgroundSignIn.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            backgroundSignIn.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            backgroundSignIn.bottomAnchor.constraint(equalTo: view.bottomAnchor)
        ])
    }
    
    // Setup title and its constraints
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
    
    // Setup container's subviews and constraints
    private func setupContainer() {
        // Add gradient layer
        container.layer.insertSublayer(gradientLayer, at: 0)
        
        // ===== Email Group =====
        let emailGroup = UIStackView(arrangedSubviews: [
            textEmail,
            inputEmail,
            errorEmail
        ])
        emailGroup.axis = .vertical
        emailGroup.alignment = .leading
        emailGroup.spacing = 6

        // ===== Password Group =====
        let passGroup = UIStackView(arrangedSubviews: [
            textPass,
            inputPass,
            errorPass
        ])
        passGroup.axis = .vertical
        passGroup.alignment = .leading
        passGroup.spacing = 6

        // ===== MAIN STACK =====
        let containerStack = UIStackView(arrangedSubviews: [
            emailGroup,
            passGroup,
            loginButton
        ])
        containerStack.axis = .vertical // xep thanh cot
        containerStack.spacing = 20
        containerStack.alignment = .center
        containerStack.translatesAutoresizingMaskIntoConstraints = false

        container.addSubview(containerStack)

        // Width cho input + button (nằm giữa)
        [inputEmail, inputPass, loginButton].forEach {
            $0.translatesAutoresizingMaskIntoConstraints = false
            $0.widthAnchor.constraint(equalTo: container.widthAnchor, multiplier: 0.85).isActive = true
            $0.heightAnchor.constraint(equalToConstant: 44).isActive = true
        }
        
        // Width cho error labels
        [errorEmail, errorPass].forEach {
            $0.translatesAutoresizingMaskIntoConstraints = false
            $0.widthAnchor.constraint(equalTo: container.widthAnchor, multiplier: 0.85).isActive = true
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
            
            containerStack.centerXAnchor.constraint(equalTo: container.centerXAnchor),
            containerStack.centerYAnchor.constraint(equalTo: container.centerYAnchor)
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

    // =====================================================
    // MARK: - ACTIONS
    // =====================================================

    // action login
    
    private func setupActions() {
        loginButton.addTarget(self, action: #selector(handleLogin), for: .touchUpInside)
    }
    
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
    
   // validate form
    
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
    
    private func isValidEmail(_ email: String) -> Bool {
        let emailRegex = "[A-Z0-9a-z._%+-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,64}"
        let emailPredicate = NSPredicate(format: "SELF MATCHES %@", emailRegex)
        return emailPredicate.evaluate(with: email)
    }
    
    private func showError(for label: UILabel, message: String) {
        label.text = message
        label.isHidden = false
    }
    
    private func hideAllErrors() {
        errorEmail.isHidden = true
        errorPass.isHidden = true
    }

    // màn hình xoay ngang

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

        // gradient container

    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        gradientLayer.frame = container.bounds
    }
}

