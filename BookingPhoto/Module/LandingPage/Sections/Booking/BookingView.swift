import UIKit

final class BookingView: UIView {
    private let viewModel = BookingViewModel()
    var onTapPackage: ((Package) -> Void)?

    private let titleLabel: UILabel = {
        let label = UILabel()
        label.text = "Package"
        label.textColor = .white
        label.font = UIFont.systemFont(ofSize: 25, weight: .bold)
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    //cuộn
    private let scrollView: UIScrollView = {
        let view = UIScrollView()
        view.showsHorizontalScrollIndicator = true // hiển thị thanh cuộn ngang
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }()
    // ngăn xếp
    private let packageStack: UIStackView = {
        let stack = UIStackView()
        stack.axis = .horizontal
        stack.spacing = 12
        stack.alignment = .fill
        stack.distribution = .fill
        stack.translatesAutoresizingMaskIntoConstraints = false
        return stack
    }()

    override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
        bindViewModel()

        // Fetch data 1 lần khi view được tạo.
        Task { [weak self] in
            await self?.viewModel.getPackage()
        }
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    private func setupUI() {
        addSubview(titleLabel)
        addSubview(scrollView)
        scrollView.addSubview(packageStack)

        NSLayoutConstraint.activate([
            titleLabel.topAnchor.constraint(equalTo: topAnchor),
            titleLabel.leadingAnchor.constraint(equalTo: leadingAnchor),
            titleLabel.trailingAnchor.constraint(equalTo: trailingAnchor),

            scrollView.topAnchor.constraint(equalTo: titleLabel.bottomAnchor, constant: 12),
            scrollView.leadingAnchor.constraint(equalTo: leadingAnchor),
            scrollView.trailingAnchor.constraint(equalTo: trailingAnchor),
            scrollView.bottomAnchor.constraint(equalTo: bottomAnchor),
            scrollView.heightAnchor.constraint(equalToConstant: 320),

            // Dùng contentLayoutGuide để scroll ngang đúng.
            packageStack.topAnchor.constraint(equalTo: scrollView.contentLayoutGuide.topAnchor),
            packageStack.leadingAnchor.constraint(equalTo: scrollView.contentLayoutGuide.leadingAnchor),
            packageStack.trailingAnchor.constraint(equalTo: scrollView.contentLayoutGuide.trailingAnchor),
            packageStack.bottomAnchor.constraint(equalTo: scrollView.contentLayoutGuide.bottomAnchor),
            packageStack.heightAnchor.constraint(equalTo: scrollView.frameLayoutGuide.heightAnchor)
        ])
    }

    private func bindViewModel() {
        // Mỗi lần state đổi thì render lại danh sách.
        viewModel.onStateChange = { [weak self] in
            self?.renderPackages()
        }
    }
    
    private func renderPackages() {
        packageStack.arrangedSubviews.forEach { $0.removeFromSuperview() }

        for item in viewModel.listPackage {
            let card = CardView()
            card.configure(item: item)
            card.onTap = { [weak self] in
                self?.onTapPackage?(item)
            }
            packageStack.addArrangedSubview(card)
        }
    }
}
