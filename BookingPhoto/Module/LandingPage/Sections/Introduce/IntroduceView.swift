import UIKit

final class IntroduceView: UIView {

    // =====================================================
    // MARK: - UI COMPONENTS
    // =====================================================

    private let textIntro: UILabel = {
        let label = UILabel()

        let title = "Booking Photo\n"
        let body = """
        Nơi lưu trữ những khoảnh khắc trọn vẹn
        Hãy để Timer lưu trữ những khoảnh khắc quý giá nhất
        """
        // Tạo một attributed string CÓ THỂ THAY ĐỔI (mutable)
        // → dùng khi muốn ghép nhiều đoạn chữ với style khác nhau
        let attr = NSMutableAttributedString(
            string: title,
            attributes: [
                .font: UIFont.systemFont(ofSize: 28, weight: .bold),
                .foregroundColor: UIColor.white
            ]
        )

        attr.append(NSAttributedString(
            string: body,
            attributes: [
                .font: UIFont.systemFont(ofSize: 18, weight: .regular),
                .foregroundColor: UIColor.white
            ]
        ))

        label.attributedText = attr
        label.numberOfLines = 0 // không giới hạn xuống dòng
        label.textAlignment = .center
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()

    override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    // =====================================================
    // MARK: - SETUP UI
    // =====================================================

    private func setupUI() {
        addSubview(textIntro)
        setupLayout()
    }

    private func setupLayout() {
        NSLayoutConstraint.activate([
            textIntro.topAnchor.constraint(equalTo: topAnchor),
            textIntro.leadingAnchor.constraint(equalTo: leadingAnchor),
            textIntro.trailingAnchor.constraint(equalTo: trailingAnchor),
            textIntro.bottomAnchor.constraint(equalTo: bottomAnchor)
        ])
    }
}
