import UIKit

class AuthViewController: UIViewController {
    
    private let backgroundAuth: UIImageView = {
        let imageView = UIImageView()
        imageView.image = UIImage(named: "imgAuth")
        imageView.contentMode = .scaleAspectFill
        imageView.translatesAutoresizingMaskIntoConstraints = false
        return imageView
    }()
    
    private let welcomeLabel: UILabel = {
        let label = UILabel()
        label.text = "Welcome Back"
        label.textColor = .white
        label.textAlignment = .center
        label.font = .systemFont(ofSize: 35, weight: .bold)
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    private let signInButton: UIButton = {
        let button = UIButton(type: .system)
        button.setTitle("SIGN IN", for: .normal)
        button.setTitleColor(.white, for: .normal)
        button.titleLabel?.font = .systemFont(ofSize: 16, weight: .semibold)
        button.backgroundColor = .clear
        button.layer.borderWidth = 1
        button.layer.borderColor = UIColor.white.cgColor
        button.layer.cornerRadius = 24
        button.clipsToBounds = true
        button.translatesAutoresizingMaskIntoConstraints = false
        return button
    }()
    
    private let signUpButton: UIButton = {
        let button = UIButton(type: .system)
        button.setTitle("SIGN UP", for: .normal)
        button.setTitleColor(.black, for: .normal)
        button.titleLabel?.font = .systemFont(ofSize: 16, weight: .semibold)
        button.backgroundColor = .white
        button.layer.borderWidth = 1
        button.layer.borderColor = UIColor.white.cgColor
        button.layer.cornerRadius = 24
        button.clipsToBounds = true
        button.translatesAutoresizingMaskIntoConstraints = false
        return button
    }()
    

    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
    }
    
    // add view
    private func setupUI() {
        view.backgroundColor = .systemBackground
        addSubviews()
        setupLayout()
        setupActions()
    }
    
    private func addSubviews() {
        view.addSubview(backgroundAuth)
        view.sendSubviewToBack(backgroundAuth)
        view.addSubview(welcomeLabel)
        view.addSubview(signInButton)
        view.addSubview(signUpButton)
    }
    
    private func setupLayout() {
        NSLayoutConstraint.activate([
            // Background
            backgroundAuth.topAnchor.constraint(equalTo: view.topAnchor),
            backgroundAuth.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            backgroundAuth.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            backgroundAuth.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            
            // Welcome Label
            welcomeLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            welcomeLabel.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 50),
            
            // Sign In Button
            signInButton.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            signInButton.bottomAnchor.constraint(equalTo: signUpButton.topAnchor, constant: -20),
            signInButton.widthAnchor.constraint(equalToConstant: 260),
            signInButton.heightAnchor.constraint(equalToConstant: 48),
            
            // Sign Up Button
            signUpButton.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            signUpButton.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor, constant: -50),
            signUpButton.widthAnchor.constraint(equalToConstant: 260),
            signUpButton.heightAnchor.constraint(equalToConstant: 48),
        ])
    }
    
    // navigate
    private func setupActions() {
        signInButton.addTarget(self, action: #selector(signInTapped), for: .touchUpInside)
        signUpButton.addTarget(self, action: #selector(signUpTapped), for: .touchUpInside)
    }
    
    // action
    @objc private func signInTapped() {
        navigationController?.pushViewController(LoginViewController(), animated: true)
    }
    
    @objc private func signUpTapped() {
        navigationController?.pushViewController(RegisterViewController(), animated: true)
    }
}
