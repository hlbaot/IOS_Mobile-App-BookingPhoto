import UIKit
import ViewAnimator
import Toast

final class LandingViewController: UIViewController {
    
    // MARK: - UI Components
    private let userIcon: UIButton = {
        let btn = UIButton(type: .system)
        let config = UIImage.SymbolConfiguration(pointSize: 24, weight: .regular)
        btn.setImage(
            UIImage(systemName: "person.crop.circle", withConfiguration: config),
            for: .normal
        )
        btn.tintColor = .black
        btn.translatesAutoresizingMaskIntoConstraints = false
        return btn
    }()
    
    private let nameApp: UILabel = {
        let label = UILabel()
        label.text = "Booking Photo"
        label.font = UIFont.italicSystemFont(ofSize: 20)
        label.textColor = .black
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    private let emailUser: UILabel = {
        let label = UILabel()
        label.numberOfLines = 0
        label.font = UIFont.italicSystemFont(ofSize: 20)
        label.textColor = .black
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    private let logoutButton: UIButton = {
        let btn = UIButton(type: .system)
        let config = UIImage.SymbolConfiguration(pointSize: 20, weight: .medium)
        btn.setImage(
            UIImage(systemName: "rectangle.portrait.and.arrow.right", withConfiguration: config),
            for: .normal
        )
        btn.tintColor = .systemRed
        btn.isHidden = true
        btn.translatesAutoresizingMaskIntoConstraints = false
        return btn
    }()
    
    private let header: UIView = {
        let view = UIView()
        view.backgroundColor = .white
        view.layer.cornerRadius = 20
        view.clipsToBounds = true
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }()
    
    private let mainLanding: UIView = {
        let view = UIView()
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }()
    
    // MARK: - Lifecycle
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        setupAction()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
                
        // Cập nhật header theo trạng thái login
        updateHeaderUI()
        
        let animations: [AnimationType] = [
            AnimationType.from(direction: .bottom, offset: 30),
            AnimationType.zoom(scale: 0.9)
        ]
        
        introView.animate(
            animations: animations,
            duration: 0.6
        )
    }
    
    // MARK: - Setup UI
    
    private func setupUI() {
        view.backgroundColor = .black
        addSubview()
        setupHeader()
        setupMain()
    }
    
    private func addSubview() {
        view.addSubview(header)
        view.addSubview(mainLanding)
        view.bringSubviewToFront(header)
    }
    
    private func setupHeader() {
        // Add subviews
        header.addSubview(emailUser)
        header.addSubview(userIcon)
        header.addSubview(nameApp)
        header.addSubview(logoutButton)
        
        // Đặt khung header ở phía trên màn hình (cách top 70), kéo full chiều ngang, cao 80pt
        NSLayoutConstraint.activate([
            header.topAnchor.constraint(equalTo: view.topAnchor, constant: 70),
            header.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            header.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            header.heightAnchor.constraint(equalToConstant: 80)
        ])
        
        // Kích thước cố định cho icon user ở header (60x60)
        NSLayoutConstraint.activate([
            userIcon.widthAnchor.constraint(equalToConstant: 60),
            userIcon.heightAnchor.constraint(equalToConstant: 60)
        ])
        
        // Căn vị trí các phần tử trong header:
        NSLayoutConstraint.activate([
            emailUser.leadingAnchor.constraint(equalTo: header.leadingAnchor, constant: 16),
            emailUser.centerYAnchor.constraint(equalTo: header.centerYAnchor),
            
            nameApp.leadingAnchor.constraint(equalTo: header.leadingAnchor, constant: 16),
            nameApp.centerYAnchor.constraint(equalTo: header.centerYAnchor),
            
            // User icon (khi chưa login)
            userIcon.trailingAnchor.constraint(equalTo: header.trailingAnchor, constant: -16),
            userIcon.centerYAnchor.constraint(equalTo: header.centerYAnchor),
            
            // Logout button (khi đã login)
            logoutButton.trailingAnchor.constraint(equalTo: header.trailingAnchor, constant: -16),
            logoutButton.centerYAnchor.constraint(equalTo: header.centerYAnchor),
            logoutButton.widthAnchor.constraint(equalToConstant: 44),
            logoutButton.heightAnchor.constraint(equalToConstant: 44),
            
            emailUser.trailingAnchor.constraint(lessThanOrEqualTo: logoutButton.leadingAnchor, constant: -12)
        ])
    }
    
    //import 3 page
    let introView = IntroduceView()
    let bookingView = BookingView()
    let feedbackView = FeedbackViewController()
    
    private func setupMain() {
        let mainStack = UIStackView(arrangedSubviews: [
            introView,
            bookingView
        ])
        mainStack.axis = .vertical
        mainStack.alignment = .fill
        mainStack.distribution = .fill
        mainStack.spacing = 24
        mainStack.translatesAutoresizingMaskIntoConstraints = false
        
        mainLanding.addSubview(mainStack)
        
        // Đặt mainLanding chiếm toàn bộ màn hình trong safe area (tràn từ trên xuống dưới)
        NSLayoutConstraint.activate([
            mainLanding.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            mainLanding.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            mainLanding.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            mainLanding.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor),
            
            mainStack.topAnchor.constraint(equalTo: mainLanding.topAnchor, constant: 100),
            mainStack.leadingAnchor.constraint(equalTo: mainLanding.leadingAnchor, constant: 16),
            mainStack.trailingAnchor.constraint(equalTo: mainLanding.trailingAnchor, constant: -16),
            mainStack.bottomAnchor.constraint(lessThanOrEqualTo: mainLanding.bottomAnchor, constant: -24)
        ])
    }
    
    // MARK: - Render UI theo ViewModel
    let viewModel = LandingVM()
    
    private func updateHeaderUI() {
        if viewModel.isLoggedIn {
            // Đã đăng nhập → hiện email + logout, ẩn icon + tên app
            emailUser.text = viewModel.emailText
            emailUser.isHidden = false
            logoutButton.isHidden = false
            userIcon.isHidden = true
            nameApp.isHidden = true
        } else {
            // Chưa đăng nhập → hiện icon + tên app, ẩn email + logout
            emailUser.isHidden = true
            logoutButton.isHidden = true
            userIcon.isHidden = false
            nameApp.isHidden = false
        }
    }
    
    // MARK: - Actions
    
    private func setupAction() {
        userIcon.addTarget(self, action: #selector(userIconTapped), for: .touchUpInside)
        logoutButton.addTarget(self, action: #selector(logoutTapped), for: .touchUpInside)
    }
    
    @objc private func userIconTapped() {
        navigationController?.pushViewController(AuthViewController(), animated: true) // navigate có nút back
    }
    
    @objc private func logoutTapped() {
        viewModel.logout()
        updateHeaderUI()
        print("🔓 Đã đăng xuất")
        view.makeToast("Đăng xuất thành công!", position: .top)
    }
}
