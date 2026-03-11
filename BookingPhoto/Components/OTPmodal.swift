import UIKit
import SwiftMessages

// Popup 6 ô nhập OTP dùng SwiftMessages
final class OTPModal: MessageView {
    
    // Callback trả OTP khi bấm Send
    var onSendOTP: ((String) -> Void)?
    
    // =====================================================
    // MARK: - GIAO DIỆN
    // =====================================================
    
    private let otpLabel: UILabel = {
        let label = UILabel()
        label.text = "Nhập mã OTP"
        label.font = .systemFont(ofSize: 22, weight: .bold)
        label.textColor = .white
        label.textAlignment = .center
        return label
    }()
    
    private let subtitleLabel: UILabel = {
        let label = UILabel()
        label.text = "Mã OTP đã được gửi đến email của bạn"
        label.font = .systemFont(ofSize: 14, weight: .regular)
        label.textColor = .lightGray
        label.textAlignment = .center
        label.numberOfLines = 0
        return label
    }()
    
    private let errorLabel: UILabel = {
        let label = UILabel()
        label.text = ""
        label.textColor = .systemRed
        label.font = .systemFont(ofSize: 12, weight: .regular)
        label.textAlignment = .center
        label.isHidden = true
        return label
    }()
    
    private let sendButton: UIButton = {
        let btn = UIButton(type: .system)
        btn.setTitle("Send", for: .normal)
        btn.setTitleColor(.white, for: .normal)
        btn.titleLabel?.font = .systemFont(ofSize: 16, weight: .semibold)
        btn.backgroundColor = .systemGreen
        btn.layer.cornerRadius = 10
        btn.translatesAutoresizingMaskIntoConstraints = false
        return btn
    }()
    
    /// 6 ô nhập OTP
    private var otpFields: [UITextField] = []
    
    private let otpStack: UIStackView = {
        let stack = UIStackView()
        stack.axis = .horizontal
        stack.spacing = 8
        stack.distribution = .fillEqually
        stack.alignment = .center
        return stack
    }()
    
    // =====================================================
    // MARK: - KHỞI TẠO
    // =====================================================
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        setupView()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) không được hỗ trợ")
    }
    
    // =====================================================
    // MARK: - CÀI ĐẶT GIAO DIỆN
    // =====================================================
    
    private func setupView() {
        backgroundColor = UIColor.darkGray
        layer.cornerRadius = 20
        clipsToBounds = true
        
        // Tạo 6 ô nhập OTP
        for i in 0..<6 {
            let tf = createOTPField(tag: i)
            otpFields.append(tf)
            otpStack.addArrangedSubview(tf)
        }
        
        // Stack chính
        let mainStack = UIStackView(arrangedSubviews: [
            otpLabel,
            subtitleLabel,
            otpStack,
            errorLabel,
            sendButton
        ])
        mainStack.axis = .vertical
        mainStack.spacing = 16
        mainStack.alignment = .center
        mainStack.translatesAutoresizingMaskIntoConstraints = false
        
        addSubview(mainStack)
        
        NSLayoutConstraint.activate([
            mainStack.topAnchor.constraint(equalTo: topAnchor, constant: 24),
            mainStack.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 20),
            mainStack.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -20),
            mainStack.bottomAnchor.constraint(equalTo: bottomAnchor, constant: -24),
            
            otpStack.widthAnchor.constraint(equalTo: mainStack.widthAnchor),
            
            sendButton.widthAnchor.constraint(equalTo: mainStack.widthAnchor),
            sendButton.heightAnchor.constraint(equalToConstant: 44),
        ])
        
        // Gán action nút Send
        sendButton.addTarget(self, action: #selector(sendTapped), for: .touchUpInside)
    }
    
    // Tạo 1 ô nhập OTP
    private func createOTPField(tag: Int) -> UITextField {
        let tf = UITextField()
        tf.tag = tag
        tf.font = .systemFont(ofSize: 24, weight: .bold)
        tf.textColor = .black
        tf.textAlignment = .center
        tf.keyboardType = .numberPad
        tf.backgroundColor = .white
        tf.layer.cornerRadius = 10
        tf.layer.borderWidth = 2
        tf.layer.borderColor = UIColor.systemGray4.cgColor
        tf.delegate = self
        tf.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            tf.widthAnchor.constraint(equalToConstant: 45),
            tf.heightAnchor.constraint(equalToConstant: 50)
        ])
        
        // Lắng nghe thay đổi text
        tf.addTarget(self, action: #selector(otpFieldChanged(_:)), for: .editingChanged)
        
        return tf
    }
    
    // =====================================================
    // MARK: - XỬ LÝ SỰ KIỆN
    // =====================================================
    
    // Bấm nút Send
    @objc private func sendTapped() {
        let otp = otpFields.map { $0.text ?? "" }.joined()
        
        guard otp.count == 6 else {
            errorLabel.text = "Vui lòng nhập đủ 6 số OTP"
            errorLabel.isHidden = false
            
            // Rung các ô chưa nhập
            otpFields.filter { ($0.text ?? "").isEmpty }.forEach { shakeField($0) }
            return
        }
        
        errorLabel.isHidden = true
        onSendOTP?(otp)
    }
    
    // Xử lý khi nhập ký tự vào ô OTP
    @objc private func otpFieldChanged(_ textField: UITextField) {
        let text = textField.text ?? ""
        
        // Chỉ giữ 1 ký tự
        if text.count > 1 {
            textField.text = String(text.suffix(1))
        }
        
        // Tự nhảy sang ô tiếp theo
        if !text.isEmpty && textField.tag < 5 {
            otpFields[textField.tag + 1].becomeFirstResponder()
        }
        
        // Đổi màu viền khi đã nhập
        textField.layer.borderColor = text.isEmpty
            ? UIColor.systemGray4.cgColor
            : UIColor.systemGreen.cgColor
    }
    
    // Hiệu ứng rung ô chưa nhập
    private func shakeField(_ field: UITextField) {
        let animation = CAKeyframeAnimation(keyPath: "transform.translation.x")
        animation.timingFunction = CAMediaTimingFunction(name: .linear)
        animation.duration = 0.4
        animation.values = [-8, 8, -6, 6, -4, 4, 0]
        field.layer.add(animation, forKey: "shake")
        field.layer.borderColor = UIColor.systemRed.cgColor
    }
    
    // =====================================================
    // MARK: - PHƯƠNG THỨC PUBLIC
    // =====================================================
    
    // Hiện/tắt loading trên nút Send
    func setLoading(loading: Bool) {
        sendButton.isEnabled = !loading
        sendButton.setTitle(loading ? "Đang xử lý..." : "Send", for: .normal)
        sendButton.alpha = loading ? 0.6 : 1.0
    }
    
    // Hiện thông báo lỗi
    func showError(_ message: String) {
        errorLabel.text = message
        errorLabel.isHidden = false
    }
}

// =====================================================
// MARK: - XỬ LÝ NHẬP LIỆU OTP
// =====================================================

extension OTPModal: UITextFieldDelegate {
    
    func textField(_ textField: UITextField, shouldChangeCharactersIn range: NSRange, replacementString string: String) -> Bool {
        // Chỉ cho nhập số
        if !string.isEmpty && !CharacterSet.decimalDigits.isSuperset(of: CharacterSet(charactersIn: string)) {
            return false
        }
        
        // Xoá → quay lại ô trước
        if string.isEmpty && textField.tag > 0 {
            textField.text = ""
            textField.layer.borderColor = UIColor.systemGray4.cgColor
            otpFields[textField.tag - 1].becomeFirstResponder()
            return false
        }
        
        return true
    }
}
