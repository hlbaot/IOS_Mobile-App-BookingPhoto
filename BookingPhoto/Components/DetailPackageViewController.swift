import UIKit
import Kingfisher
import Toast

final class DetailPackageVC: UIViewController {
    private let item: Package
    private let viewModel = BookingViewModel()
    
    // Cuộn dọc toàn màn để không che nội dung khi form dài.
    private let scrollView: UIScrollView = {
        let view = UIScrollView()
        view.showsVerticalScrollIndicator = true
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }()
    
    private let contentView: UIView = {
        let view = UIView()
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }()
    
    private let contentStack: UIStackView = {
        let stack = UIStackView()
        stack.axis = .vertical
        stack.spacing = 16
        stack.alignment = .fill
        stack.distribution = .fill
        stack.translatesAutoresizingMaskIntoConstraints = false
        return stack
    }()
    
    // Gallery ảnh ngang ở đầu trang.
    private let imageScrollView: UIScrollView = {
        let view = UIScrollView()
        view.showsHorizontalScrollIndicator = true
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }()
    
    private let imageStack: UIStackView = {
        let stack = UIStackView()
        stack.axis = .horizontal
        stack.spacing = 10
        stack.alignment = .fill
        stack.distribution = .fill
        stack.translatesAutoresizingMaskIntoConstraints = false
        return stack
    }()
    
    // Card hiển thị thông tin gói.
    private let detailCard: UIView = {
        let view = UIView()
        
        view.backgroundColor = UIColor.white.withAlphaComponent(0.06)
        view.layer.cornerRadius = 14
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }()
    
    private let detailStack: UIStackView = {
        let stack = UIStackView()
        stack.axis = .vertical
        stack.spacing = 8
        stack.alignment = .fill
        stack.distribution = .fill
        stack.translatesAutoresizingMaskIntoConstraints = false
        return stack
    }()
    
    private let nameLabel = UILabel()
    private let priceLabel = UILabel()
    private let descriptionLabel = UILabel()
    
    // Card form booking nằm dưới phần detail.
    private let formBookingView: UIView = {
        let view = UIView()
        view.backgroundColor = UIColor(white: 0.12, alpha: 1)
        view.layer.cornerRadius = 20
        view.layer.borderWidth = 1
        view.layer.borderColor = UIColor.white.withAlphaComponent(0.1).cgColor
        view.clipsToBounds = true
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }()
    
    private let textEmail = makeFieldLabel("Email")
    private let textDateTime = makeFieldLabel("Date & Time")
    private let textAddress = makeFieldLabel("Address")
    private let textNote = makeFieldLabel("Note")
    
    private let inputEmail: UITextField = {
        let tf = UITextField()
        tf.isEnabled = false
        tf.textColor = .darkGray
        tf.backgroundColor = UIColor.white.withAlphaComponent(0.92)
        tf.layer.cornerRadius = 10
        tf.leftView = UIView(frame: CGRect(x: 0, y: 0, width: 12, height: 1))
        tf.isUserInteractionEnabled = false
        tf.leftViewMode = .always
        tf.translatesAutoresizingMaskIntoConstraints = false
        
        // Thiết lập placeholder với font đậm
        let placeholderText = UserDefaultsStorage.shared.getEmail() ?? ""
        let attributes: [NSAttributedString.Key: Any] = [
            .font: UIFont.boldSystemFont(ofSize: 16),
            .foregroundColor: UIColor.darkGray
        ]
        tf.attributedPlaceholder = NSAttributedString(string: placeholderText, attributes: attributes)
        
        return tf
    }()
    
    private let inputDateTime: UIView = {
        let view = UIView()
        view.backgroundColor = UIColor.white.withAlphaComponent(0.92)
        view.layer.cornerRadius = 10
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }()
    
    private let datePlaceholderLabel: UILabel = {
        let label = UILabel()
        label.text = "--:-- dd/MM/yyyy"
        label.textColor = .black
        label.font = .systemFont(ofSize: 17, weight: .medium)
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    private let calendarIconView: UIImageView = {
        let imageView = UIImageView()
        imageView.image = UIImage(systemName: "calendar")
        imageView.tintColor = .black
        imageView.contentMode = .scaleAspectFit
        imageView.translatesAutoresizingMaskIntoConstraints = false
        return imageView
    }()
    
    // Nút trong suốt để tap mở date picker.
    private let dateTapButton: UIButton = {
        let button = UIButton(type: .custom)
        button.translatesAutoresizingMaskIntoConstraints = false
        return button
    }()
    
    private let inputAddress = makeTextField("Enter your location")
    private let inputNote = makeTextField("Enter additional notes")
    
    private let btnSend: UIButton = {
        let btn = UIButton(type: .system)
        btn.setTitle("Gửi yêu cầu  →", for: .normal)
        btn.setTitleColor(.white, for: .normal)
        btn.titleLabel?.font = .systemFont(ofSize: 16, weight: .bold)
        btn.layer.cornerRadius = 14
        btn.clipsToBounds = true
        btn.translatesAutoresizingMaskIntoConstraints = false
        return btn
    }()
    
    // Proxy field dùng để bật inputView là UIDatePicker.
    private let dateProxyField = UITextField()
    private let datePicker = UIDatePicker()
    
    init(item: Package) {
        self.item = item
        super.init(nibName: nil, bundle: nil)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .black
        title = "Detail Package"
        setupDatePicker()
        setupUI()
        setupActions()
        renderData()
    }

    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
    }
    
    // Setup layout tổng của màn detail.
    private func setupUI() {
        view.addSubview(scrollView)
        scrollView.addSubview(contentView)
        contentView.addSubview(contentStack)
        
        contentStack.addArrangedSubview(imageScrollView)
        contentStack.addArrangedSubview(detailCard)
        contentStack.addArrangedSubview(formBookingView)
        
        imageScrollView.addSubview(imageStack)
        setupDetailSection()
        setupFormBooking()
        
        NSLayoutConstraint.activate([
            scrollView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            scrollView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            scrollView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            scrollView.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            
            contentView.topAnchor.constraint(equalTo: scrollView.contentLayoutGuide.topAnchor),
            contentView.leadingAnchor.constraint(equalTo: scrollView.contentLayoutGuide.leadingAnchor),
            contentView.trailingAnchor.constraint(equalTo: scrollView.contentLayoutGuide.trailingAnchor),
            contentView.bottomAnchor.constraint(equalTo: scrollView.contentLayoutGuide.bottomAnchor),
            contentView.widthAnchor.constraint(equalTo: scrollView.frameLayoutGuide.widthAnchor),
            
            contentStack.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 12),
            contentStack.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 16),
            contentStack.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -16),
            contentStack.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -20),
            
            imageScrollView.heightAnchor.constraint(equalToConstant: 300),
            detailCard.heightAnchor.constraint(greaterThanOrEqualToConstant: 120),
            formBookingView.heightAnchor.constraint(greaterThanOrEqualToConstant: 320),
            
            imageStack.topAnchor.constraint(equalTo: imageScrollView.contentLayoutGuide.topAnchor),
            imageStack.leadingAnchor.constraint(equalTo: imageScrollView.contentLayoutGuide.leadingAnchor),
            imageStack.trailingAnchor.constraint(equalTo: imageScrollView.contentLayoutGuide.trailingAnchor),
            imageStack.bottomAnchor.constraint(equalTo: imageScrollView.contentLayoutGuide.bottomAnchor),
            imageStack.heightAnchor.constraint(equalTo: imageScrollView.frameLayoutGuide.heightAnchor)
        ])
    }
    
    // Setup phần text mô tả gói.
    private func setupDetailSection() {
        detailCard.addSubview(detailStack)
        NSLayoutConstraint.activate([
            detailStack.topAnchor.constraint(equalTo: detailCard.topAnchor, constant: 14),
            detailStack.leadingAnchor.constraint(equalTo: detailCard.leadingAnchor, constant: 14),
            detailStack.trailingAnchor.constraint(equalTo: detailCard.trailingAnchor, constant: -14),
            detailStack.bottomAnchor.constraint(equalTo: detailCard.bottomAnchor, constant: -14)
        ])
        
        [nameLabel, priceLabel, descriptionLabel].forEach {
            $0.textColor = .white
            $0.numberOfLines = 0
            detailStack.addArrangedSubview($0)
        }
        nameLabel.font = .systemFont(ofSize: 29, weight: .bold)
        priceLabel.font = .systemFont(ofSize: 19, weight: .semibold)
        descriptionLabel.font = .systemFont(ofSize: 17, weight: .regular)
    }
    
    // Setup form booking và các ô input.
    private func setupFormBooking() {
        let emailGroup = makeFieldGroup(label: textEmail, input: inputEmail)
        let dateGroup = makeFieldGroup(label: textDateTime, input: inputDateTime)
        let addressGroup = makeFieldGroup(label: textAddress, input: inputAddress)
        let noteGroup = makeFieldGroup(label: textNote, input: inputNote)
        
        // Divider line
        let divider = UIView()
        divider.backgroundColor = UIColor.white.withAlphaComponent(0.08)
        divider.translatesAutoresizingMaskIntoConstraints = false
        divider.heightAnchor.constraint(equalToConstant: 1).isActive = true

        let formStack = UIStackView(arrangedSubviews: [emailGroup, divider, dateGroup, addressGroup, noteGroup, btnSend])
        formStack.axis = .vertical
        formStack.alignment = .fill
        formStack.spacing = 16
        formStack.translatesAutoresizingMaskIntoConstraints = false
        formBookingView.addSubview(formStack)
        
        inputDateTime.addSubview(datePlaceholderLabel)
        inputDateTime.addSubview(calendarIconView)
        inputDateTime.addSubview(dateTapButton)
        dateTapButton.addTarget(self, action: #selector(openDatePicker), for: .touchUpInside)
        
        [inputEmail, inputDateTime, inputAddress, inputNote, btnSend].forEach {
            $0.heightAnchor.constraint(equalToConstant: 48).isActive = true
        }
        
        NSLayoutConstraint.activate([
            formStack.topAnchor.constraint(equalTo: formBookingView.topAnchor, constant: 20),
            formStack.leadingAnchor.constraint(equalTo: formBookingView.leadingAnchor, constant: 20),
            formStack.trailingAnchor.constraint(equalTo: formBookingView.trailingAnchor, constant: -20),
            formStack.bottomAnchor.constraint(equalTo: formBookingView.bottomAnchor, constant: -20),
            
            datePlaceholderLabel.leadingAnchor.constraint(equalTo: inputDateTime.leadingAnchor, constant: 12),
            datePlaceholderLabel.centerYAnchor.constraint(equalTo: inputDateTime.centerYAnchor),
            calendarIconView.trailingAnchor.constraint(equalTo: inputDateTime.trailingAnchor, constant: -12),
            calendarIconView.centerYAnchor.constraint(equalTo: inputDateTime.centerYAnchor),
            calendarIconView.widthAnchor.constraint(equalToConstant: 22),
            calendarIconView.heightAnchor.constraint(equalToConstant: 22),
            
            dateTapButton.topAnchor.constraint(equalTo: inputDateTime.topAnchor),
            dateTapButton.leadingAnchor.constraint(equalTo: inputDateTime.leadingAnchor),
            dateTapButton.trailingAnchor.constraint(equalTo: inputDateTime.trailingAnchor),
            dateTapButton.bottomAnchor.constraint(equalTo: inputDateTime.bottomAnchor)
        ])
    }
    
    // Cấu hình date picker để mở khi tap vào ô Date & Time.
    private func setupDatePicker() {
        dateProxyField.alpha = 0.01
        dateProxyField.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(dateProxyField)

        NSLayoutConstraint.activate([
            dateProxyField.topAnchor.constraint(equalTo: view.topAnchor),
            dateProxyField.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            dateProxyField.widthAnchor.constraint(equalToConstant: 1),
            dateProxyField.heightAnchor.constraint(equalToConstant: 1)
        ])
        
        datePicker.datePickerMode = .dateAndTime
        if #available(iOS 13.4, *) {
            datePicker.preferredDatePickerStyle = .wheels
        }
        datePicker.locale = Locale(identifier: "vi_VN")
        datePicker.addTarget(self, action: #selector(dateChanged), for: .valueChanged)
        dateProxyField.inputView = datePicker
        
        let toolbar = UIToolbar()
        toolbar.sizeToFit()
        toolbar.items = [
            UIBarButtonItem(barButtonSystemItem: .flexibleSpace, target: nil, action: nil),
            UIBarButtonItem(title: "Done", style: .done, target: self, action: #selector(closeDatePicker))
        ]
        dateProxyField.inputAccessoryView = toolbar
    }
    
    // Mở picker ngày giờ.
    @objc private func openDatePicker() {
        print("📅 Open date picker")
        dateProxyField.becomeFirstResponder()
    }
    
    // Đóng picker ngày giờ.
    @objc private func closeDatePicker() {
        dateProxyField.resignFirstResponder()
    }

    // Gắn sự kiện cho nút Send.
    private func setupActions() {
        btnSend.addTarget(self, action: #selector(handleSubmitBooking), for: .touchUpInside)
    }

    // Cập nhật text hiển thị sau khi chọn ngày giờ.
    @objc private func dateChanged() {
        let formatter = DateFormatter()
        formatter.locale = Locale(identifier: "vi_VN")
        formatter.dateFormat = "HH:mm dd/MM/yyyy"
        datePlaceholderLabel.text = formatter.string(from: datePicker.date)
    }

    // Validate form và gọi API submit booking.
    @objc private func handleSubmitBooking() {
        let address = inputAddress.text?.trimmingCharacters(in: .whitespacesAndNewlines) ?? ""
        let message = inputNote.text?.trimmingCharacters(in: .whitespacesAndNewlines)
        let selectedDateText = datePlaceholderLabel.text ?? ""

        guard selectedDateText != "--:-- dd/MM/yyyy" else {
            view.makeToast("Vui lòng chọn ngày giờ", position: .top)
            return
        }

        guard !address.isEmpty else {
            view.makeToast("Vui lòng nhập địa chỉ", position: .top)
            return
        }

        let booking = formBooking(
            bookTime: iso8601String(from: datePicker.date),
            location: address,
            message: message?.isEmpty == true ? nil : message
        )

        btnSend.isEnabled = false
        btnSend.setTitle("Đang gửi...", for: .normal)

        Task { [weak self] in
            guard let self else { return }
            let success = await self.viewModel.submitPackage(packageId: self.item.id, booking: booking)

            self.btnSend.isEnabled = true
            self.btnSend.setTitle("Đặt lịch →", for: .normal)

            if success {
                print("✅ Submit booking success")
                self.view.makeToast("Đặt gói thành công", position: .top)
                try? await Task.sleep(nanoseconds: 1_000_000_000)
                self.navigationController?.popViewController(animated: true)
            } else {
                print("❌ Submit booking failed: \(self.viewModel.errMess ?? "unknown error")")
                self.view.makeToast("Không thể đặt gói", position: .top)
            }
        }
    }
    
    // Render dữ liệu package ra UI.
    private func renderData() {
        nameLabel.text = item.name
        priceLabel.text = "Price: \(formatPrice(item.price))"
        descriptionLabel.text = "Description: \(item.description ?? "Không có mô tả")"
        
        imageStack.arrangedSubviews.forEach { $0.removeFromSuperview() }
        let urls = item.imageUrls ?? []
        
        if urls.isEmpty {
            imageStack.addArrangedSubview(makeEmptyImageView())
            return
        }
        
        for urlText in urls {
            let imageView = makeImageView()
            if let url = URL(string: urlText) {
                imageView.kf.setImage(with: url)
            }
            imageStack.addArrangedSubview(imageView)
        }
    }
    
    // Tạo 1 ảnh trong gallery ngang.
    private func makeImageView() -> UIImageView {
        let imageView = UIImageView()
        imageView.contentMode = .scaleAspectFill
        imageView.backgroundColor = UIColor(white: 1, alpha: 0.1)
        imageView.layer.cornerRadius = 12
        imageView.clipsToBounds = true
        imageView.translatesAutoresizingMaskIntoConstraints = false
        imageView.widthAnchor.constraint(equalToConstant: 180).isActive = true
        return imageView
    }
    
    // Placeholder khi package không có ảnh.
    private func makeEmptyImageView() -> UIView {
        let box = UIView()
        box.backgroundColor = UIColor(white: 1, alpha: 0.08)
        box.layer.cornerRadius = 12
        box.translatesAutoresizingMaskIntoConstraints = false
        box.widthAnchor.constraint(equalToConstant: 180).isActive = true
        
        let label = UILabel()
        label.text = "Không có ảnh"
        label.textColor = .lightGray
        label.textAlignment = .center
        label.translatesAutoresizingMaskIntoConstraints = false
        box.addSubview(label)
        
        NSLayoutConstraint.activate([
            label.centerXAnchor.constraint(equalTo: box.centerXAnchor),
            label.centerYAnchor.constraint(equalTo: box.centerYAnchor)
        ])
        return box
    }
    
    // Format giá tiền để hiển thị.
    private func formatPrice(_ value: Double) -> String {
        let formatter = NumberFormatter()
        formatter.numberStyle = .decimal
        return "\(formatter.string(from: NSNumber(value: value)) ?? "\(value)") VND"
    }

    private func iso8601String(from date: Date) -> String {
        let formatter = ISO8601DateFormatter()
        formatter.formatOptions = [.withInternetDateTime]
        return formatter.string(from: date)
    }

    private static func makeFieldLabel(_ text: String) -> UILabel {
        let label = UILabel()
        label.text = text
        label.textColor = .white
        label.font = .systemFont(ofSize: 16, weight: .semibold)
        return label
    }
    
    private static func makeTextField(_ placeholder: String) -> UITextField {
        let tf = UITextField()
        tf.placeholder = placeholder
        tf.backgroundColor = UIColor.white.withAlphaComponent(0.06)
        tf.textColor = .white
        tf.layer.cornerRadius = 12
        tf.layer.borderWidth = 1
        tf.layer.borderColor = UIColor.white.withAlphaComponent(0.08).cgColor
        tf.leftView = UIView(frame: CGRect(x: 0, y: 0, width: 14, height: 1))
        tf.leftViewMode = .always
        tf.attributedPlaceholder = NSAttributedString(
            string: placeholder,
            attributes: [.foregroundColor: UIColor.white.withAlphaComponent(0.35)]
        )
        tf.translatesAutoresizingMaskIntoConstraints = false
        return tf
    }
    
    private func makeFieldGroup(label: UILabel, input: UIView) -> UIStackView {
        let stack = UIStackView(arrangedSubviews: [label, input])
        stack.axis = .vertical
        stack.alignment = .fill
        stack.spacing = 8
        return stack
    }
}
