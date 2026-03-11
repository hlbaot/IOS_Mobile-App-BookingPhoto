import UIKit
import Toast

final class FeedbackViewController: UIView {

    // ViewModel xử lý state và submit feedback.
    private let viewModel = FeedbackViewModel()

    // Lưu danh sách nút sao để render màu khi chọn.
    private var starButtons: [UIButton] = []

   

    // Tiêu đề section
    private let titleLabel: UILabel = {
        let label = UILabel()
        label.text = "Feedback"
        label.textColor = .white
        label.font = UIFont.systemFont(ofSize: 25, weight: .bold)
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()

    // Khung chứa toàn bộ form feedback với gradient border
    private let formCard: UIView = {
        let view = UIView()
        view.backgroundColor = UIColor(white: 0.12, alpha: 1)
        view.layer.cornerRadius = 20
        view.layer.borderWidth = 1
        view.layer.borderColor = UIColor.white.withAlphaComponent(0.1).cgColor
        view.clipsToBounds = true
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }()

    // Label của ô email.
    private let emailLabel: UILabel = {
        let label = UILabel()
        label.text = "Email"
        label.textColor = UIColor.white.withAlphaComponent(0.85)
        label.font = .systemFont(ofSize: 14, weight: .semibold)
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()

    // Label của cụm chọn số sao.
    private let ratingLabel: UILabel = {
        let label = UILabel()
        label.text = "Rating"
        label.textColor = UIColor.white.withAlphaComponent(0.85)
        label.font = .systemFont(ofSize: 14, weight: .semibold)
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()

    // Label của ô nhập mô tả feedback.
    private let descriptionLabel: UILabel = {
        let label = UILabel()
        label.text = "Description"
        label.textColor = UIColor.white.withAlphaComponent(0.85)
        label.font = .systemFont(ofSize: 14, weight: .semibold)
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()

    // Ô email chỉ đọc
    private let inputEmail: UITextField = {
        let tf = UITextField()
        tf.isEnabled = false
        tf.textColor = UIColor.white.withAlphaComponent(0.5)
        tf.font = .systemFont(ofSize: 15, weight: .regular)
        tf.backgroundColor = UIColor.white.withAlphaComponent(0.06)
        tf.layer.cornerRadius = 12
        tf.layer.borderWidth = 1
        tf.layer.borderColor = UIColor.white.withAlphaComponent(0.08).cgColor
        tf.leftView = UIView(frame: CGRect(x: 0, y: 0, width: 14, height: 1))
        tf.leftViewMode = .always
        tf.translatesAutoresizingMaskIntoConstraints = false
        return tf
    }()

    /// Gọi method này khi login/logout để cập nhật ô email.
    func refreshEmail() {
        inputEmail.text = UserDefaultsStorage.shared.getEmail() ?? ""
    }

    // Hàng ngang chứa 5 nút sao
    private let ratingStack: UIStackView = {
        let stack = UIStackView()
        stack.axis = .horizontal
        stack.spacing = 8
        stack.alignment = .center
        stack.distribution = .fill
        stack.translatesAutoresizingMaskIntoConstraints = false
        return stack
    }()

    // Label hiển thị số sao đã chọn
    private let ratingValueLabel: UILabel = {
        let label = UILabel()
        label.text = ""
        label.textColor = .systemYellow
        label.font = .systemFont(ofSize: 14, weight: .semibold)
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()

    // Ô nhập nội dung feedback
    private let inputDescription: UITextView = {
        let tv = UITextView()
        tv.backgroundColor = UIColor.white.withAlphaComponent(0.06)
        tv.textColor = .white
        tv.font = .systemFont(ofSize: 15, weight: .regular)
        tv.layer.cornerRadius = 12
        tv.layer.borderWidth = 1
        tv.layer.borderColor = UIColor.white.withAlphaComponent(0.08).cgColor
        tv.textContainerInset = UIEdgeInsets(top: 14, left: 10, bottom: 14, right: 10)
        tv.translatesAutoresizingMaskIntoConstraints = false
        return tv
    }()

    // Placeholder hiện khi ô mô tả đang trống
    private let placeholderDescription: UILabel = {
        let label = UILabel()
        label.text = "Nhập cảm nhận của bạn..."
        label.textColor = UIColor.white.withAlphaComponent(0.3)
        label.font = .systemFont(ofSize: 15, weight: .regular)
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()

    // Nút gửi feedback
    private let sendButton: UIButton = {
        let button = UIButton(type: .system)
        button.setTitle("Gửi đánh giá  →", for: .normal)
        button.setTitleColor(.white, for: .normal)
        button.titleLabel?.font = .systemFont(ofSize: 16, weight: .bold)
        button.layer.cornerRadius = 14
        button.clipsToBounds = true
        button.translatesAutoresizingMaskIntoConstraints = false
        return button
    }()

    // MARK: - Init

    override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
        setupActions()
        bindViewModel()
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    override func layoutSubviews() {
        super.layoutSubviews()
    }

    // MARK: - Setup UI

    private func setupUI() {
        addSubview(titleLabel)
        addSubview(formCard)

        inputDescription.addSubview(placeholderDescription)
        setupRatingStars()
        setupFormCard()
        setupLayout()
    }

    private func setupFormCard() {
        // Email group
        let emailGroup = makeFieldGroup(label: emailLabel, content: inputEmail)

        // Rating row: stars + value label
        let ratingRow = UIStackView(arrangedSubviews: [ratingStack, ratingValueLabel])
        ratingRow.axis = .horizontal
        ratingRow.spacing = 10
        ratingRow.alignment = .center
        let ratingGroup = makeFieldGroup(label: ratingLabel, content: ratingRow)

        // Description group
        let descriptionGroup = makeFieldGroup(label: descriptionLabel, content: inputDescription)

        // Divider line
        let divider = UIView()
        divider.backgroundColor = UIColor.white.withAlphaComponent(0.08)
        divider.translatesAutoresizingMaskIntoConstraints = false
        divider.heightAnchor.constraint(equalToConstant: 1).isActive = true



        // Main form stack
        let formStack = UIStackView(arrangedSubviews: [
            emailGroup,
            divider,
            descriptionGroup,
            ratingGroup,
            sendButton
        ])
        formStack.axis = .vertical
        formStack.spacing = 16
        formStack.alignment = .fill
        formStack.translatesAutoresizingMaskIntoConstraints = false
        formCard.addSubview(formStack)

        NSLayoutConstraint.activate([
            inputEmail.heightAnchor.constraint(equalToConstant: 48),
            ratingStack.heightAnchor.constraint(equalToConstant: 36),
            inputDescription.heightAnchor.constraint(equalToConstant: 130),
            sendButton.heightAnchor.constraint(equalToConstant: 50),

            formStack.topAnchor.constraint(equalTo: formCard.topAnchor, constant: 20),
            formStack.leadingAnchor.constraint(equalTo: formCard.leadingAnchor, constant: 20),
            formStack.trailingAnchor.constraint(equalTo: formCard.trailingAnchor, constant: -20),
            formStack.bottomAnchor.constraint(equalTo: formCard.bottomAnchor, constant: -20),

            placeholderDescription.topAnchor.constraint(equalTo: inputDescription.topAnchor, constant: 14),
            placeholderDescription.leadingAnchor.constraint(equalTo: inputDescription.leadingAnchor, constant: 16)
        ])
    }

    private func setupLayout() {
        NSLayoutConstraint.activate([
            titleLabel.topAnchor.constraint(equalTo: topAnchor),
            titleLabel.leadingAnchor.constraint(equalTo: leadingAnchor),
            titleLabel.trailingAnchor.constraint(equalTo: trailingAnchor),

            formCard.topAnchor.constraint(equalTo: titleLabel.bottomAnchor, constant: 16),
            formCard.leadingAnchor.constraint(equalTo: leadingAnchor),
            formCard.trailingAnchor.constraint(equalTo: trailingAnchor),
            formCard.bottomAnchor.constraint(equalTo: bottomAnchor)
        ])
    }

    // Gom label và content thành nhóm dọc
    private func makeFieldGroup(label: UILabel, content: UIView) -> UIStackView {
        let stack = UIStackView(arrangedSubviews: [label, content])
        stack.axis = .vertical
        stack.spacing = 8
        stack.alignment = .fill
        return stack
    }

    // Tạo 5 nút sao
    private func setupRatingStars() {
        let config = UIImage.SymbolConfiguration(pointSize: 28, weight: .medium)
        for index in 1...5 {
            let button = UIButton(type: .system)
            button.tag = index
            button.setImage(UIImage(systemName: "star.fill", withConfiguration: config), for: .normal)
            button.tintColor = UIColor.white.withAlphaComponent(0.2)
            button.contentHorizontalAlignment = .fill
            button.contentVerticalAlignment = .fill
            button.translatesAutoresizingMaskIntoConstraints = false
            button.widthAnchor.constraint(equalToConstant: 36).isActive = true
            button.heightAnchor.constraint(equalToConstant: 36).isActive = true
            button.addTarget(self, action: #selector(handleTapStar(_:)), for: .touchUpInside)
            ratingStack.addArrangedSubview(button)
            starButtons.append(button)
        }
    }

    // MARK: - ViewModel Binding

    private func bindViewModel() {
        viewModel.onStateChange = { [weak self] in
            guard let self else { return }
            self.renderRating()
            self.sendButton.isEnabled = !self.viewModel.isLoading
            self.sendButton.alpha = self.viewModel.isLoading ? 0.6 : 1
        }
        renderRating()
    }

    // Tô vàng các sao đã chọn
    private func renderRating() {
        let selected = viewModel.selectedRating
        for button in starButtons {
            UIView.animate(withDuration: 0.15) {
                button.tintColor = button.tag <= selected
                    ? .systemYellow
                    : UIColor.white.withAlphaComponent(0.2)
                button.transform = button.tag <= selected
                    ? CGAffineTransform(scaleX: 1.15, y: 1.15)
                    : .identity
            }
        }
        ratingValueLabel.text = selected > 0 ? "\(selected)/5" : ""
    }

    // MARK: - Actions

    private func setupActions() {
        inputDescription.delegate = self
        sendButton.addTarget(self, action: #selector(handleSendFeedback), for: .touchUpInside)
    }

    @objc private func handleTapStar(_ sender: UIButton) {
        viewModel.updateRating(sender.tag)
    }

    @objc private func handleSendFeedback() {
        // Kiểm tra đăng nhập trước khi gửi feedback
        guard KeychainStorage.shared.getToken() != nil else {
            makeToast("Vui lòng đăng nhập để gửi đánh giá", position: .top)
            return
        }

        let content = inputDescription.text.trimmingCharacters(in: .whitespacesAndNewlines)

        guard viewModel.selectedRating > 0 else {
            makeToast("Vui lòng chọn số sao", position: .top)
            return
        }

        guard !content.isEmpty else {
            makeToast("Vui lòng nhập nội dung đánh giá", position: .top)
            return
        }

        // Animation nhấn nút
        UIView.animate(withDuration: 0.1, animations: {
            self.sendButton.transform = CGAffineTransform(scaleX: 0.96, y: 0.96)
        }) { _ in
            UIView.animate(withDuration: 0.1) {
                self.sendButton.transform = .identity
            }
        }

        let request = formFeedback(ratingIndex: viewModel.selectedRating, content: content)

        Task { [weak self] in
            guard let self else { return }
            let success = await self.viewModel.submitFeedback(req: request)
            if success {
                self.makeToast("Gửi đánh giá thành công", position: .top)
                self.inputDescription.text = ""
                self.placeholderDescription.isHidden = false
                self.viewModel.updateRating(0)
            } else {
                self.makeToast(self.viewModel.errMess ?? "Không thể gửi đánh giá", position: .top)
            }
        }
    }
}

extension FeedbackViewController: UITextViewDelegate {
    func textViewDidChange(_ textView: UITextView) {
        placeholderDescription.isHidden = !textView.text.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
    }
}
