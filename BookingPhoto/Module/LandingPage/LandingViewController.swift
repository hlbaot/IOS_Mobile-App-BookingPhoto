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
    
    // ScrollView cuộn dọc toàn bộ nội dung
    private let scrollView: UIScrollView = {
        let sv = UIScrollView()
        sv.showsVerticalScrollIndicator = true
        sv.alwaysBounceVertical = true
        sv.translatesAutoresizingMaskIntoConstraints = false
        return sv
    }()
    
    // StackView chứa toàn bộ nội dung bên trong scrollView
    private let contentStack: UIStackView = {
        let stack = UIStackView()
        stack.axis = .vertical
        stack.alignment = .fill
        stack.distribution = .fill
        stack.spacing = 24
        stack.translatesAutoresizingMaskIntoConstraints = false
        return stack
    }()
    
    // MARK: - Child Views
    let introView = IntroduceView()
    let bookingView = BookingView()
    let feedbackView = FeedbackViewController()
    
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
        
        // Cập nhật email trong form feedback
        feedbackView.refreshEmail()
        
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
        
        // 1. Add scrollView vào view chính
        view.addSubview(scrollView)
        
        // 2. Add contentStack vào scrollView
        scrollView.addSubview(contentStack)
        
        // 3. Add các section vào contentStack
        contentStack.addArrangedSubview(introView)
        contentStack.addArrangedSubview(bookingView)
        contentStack.addArrangedSubview(feedbackView)
        
        // 4. Add header lên trên cùng (floating)
        view.addSubview(header)
        
        setupHeader()
        setupScrollViewLayout()
    }
    
    private func setupHeader() {
        header.addSubview(emailUser)
        header.addSubview(userIcon)
        header.addSubview(nameApp)
        header.addSubview(logoutButton)
        
        // Header cố định phía trên màn hình
        NSLayoutConstraint.activate([
            header.topAnchor.constraint(equalTo: view.topAnchor, constant: 70),
            header.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            header.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            header.heightAnchor.constraint(equalToConstant: 80)
        ])
        
        // Kích thước icon user
        NSLayoutConstraint.activate([
            userIcon.widthAnchor.constraint(equalToConstant: 60),
            userIcon.heightAnchor.constraint(equalToConstant: 60)
        ])
        
        // Vị trí các phần tử trong header
        NSLayoutConstraint.activate([
            emailUser.leadingAnchor.constraint(equalTo: header.leadingAnchor, constant: 16),
            emailUser.centerYAnchor.constraint(equalTo: header.centerYAnchor),
            
            nameApp.leadingAnchor.constraint(equalTo: header.leadingAnchor, constant: 16),
            nameApp.centerYAnchor.constraint(equalTo: header.centerYAnchor),
            
            userIcon.trailingAnchor.constraint(equalTo: header.trailingAnchor, constant: -16),
            userIcon.centerYAnchor.constraint(equalTo: header.centerYAnchor),
            
            logoutButton.trailingAnchor.constraint(equalTo: header.trailingAnchor, constant: -16),
            logoutButton.centerYAnchor.constraint(equalTo: header.centerYAnchor),
            logoutButton.widthAnchor.constraint(equalToConstant: 44),
            logoutButton.heightAnchor.constraint(equalToConstant: 44),
            
            emailUser.trailingAnchor.constraint(lessThanOrEqualTo: logoutButton.leadingAnchor, constant: -12)
        ])
    }
    
    private func setupScrollViewLayout() {
        // ScrollView full-screen trong safe area
        NSLayoutConstraint.activate([
            scrollView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            scrollView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            scrollView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            scrollView.bottomAnchor.constraint(equalTo: view.bottomAnchor)
        ])
        
        // ContentStack pin vào scrollView.contentLayoutGuide
        NSLayoutConstraint.activate([
            contentStack.topAnchor.constraint(equalTo: scrollView.contentLayoutGuide.topAnchor, constant: 100),
            contentStack.leadingAnchor.constraint(equalTo: scrollView.contentLayoutGuide.leadingAnchor, constant: 16),
            contentStack.trailingAnchor.constraint(equalTo: scrollView.contentLayoutGuide.trailingAnchor, constant: -16),
            contentStack.bottomAnchor.constraint(equalTo: scrollView.contentLayoutGuide.bottomAnchor, constant: -24)
        ])
        
        // ContentStack width = scrollView width - 32 (padding 16 mỗi bên)
        contentStack.widthAnchor.constraint(
            equalTo: scrollView.frameLayoutGuide.widthAnchor,
            constant: -32
        ).isActive = true
    }
    
    // MARK: - Render UI theo ViewModel
    let viewModel = LandingVM()
    
    private func updateHeaderUI() {
        if viewModel.isLoggedIn {
            emailUser.text = viewModel.emailText
            emailUser.isHidden = false
            logoutButton.isHidden = false
            userIcon.isHidden = true
            nameApp.isHidden = true
        } else {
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
        bookingView.onTapPackage = { [weak self] item in
            if self?.viewModel.isLoggedIn == true{
                self?.navigationController?.pushViewController(DetailPackageVC(item: item), animated: true)
            }else{
                self?.userIconTapped()
            }
            
        }
    }
    
    @objc private func userIconTapped() {
        navigationController?.pushViewController(AuthViewController(), animated: true)
    }
    
    @objc private func logoutTapped() {
        viewModel.logout()
        updateHeaderUI()
        feedbackView.refreshEmail()
        print("🔓 Đã đăng xuất")
        view.makeToast("Đăng xuất thành công!", position: .top)
    }
}
