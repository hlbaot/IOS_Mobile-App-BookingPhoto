import UIKit
import Kingfisher

final class BookingView: UIView {
    private let viewModel = BookingViewModel()

    private let titleLabel: UILabel = {
        let label = UILabel()
        label.text = "Package"
        label.textColor = .white
        label.font = UIFont.systemFont(ofSize: 25, weight: .bold)
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()

    private let scrollView: UIScrollView = {
        let view = UIScrollView()
        view.showsHorizontalScrollIndicator = true // hiển thị thanh cuộn ngang
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }()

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
            packageStack.addArrangedSubview(makeCard(for: item))
        }
    }

    private func makeCard(for item: Package) -> UIView {
        let card = UIView()
        card.backgroundColor = UIColor(white: 1.0, alpha: 0.12)
        card.layer.cornerRadius = 14
        card.clipsToBounds = true
        card.translatesAutoresizingMaskIntoConstraints = false
        card.widthAnchor.constraint(equalToConstant: 250).isActive = true
        card.heightAnchor.constraint(equalToConstant: 300).isActive = true
        
        let imageView = UIImageView()
        if let urls = item.imageUrls,
           urls.indices.contains(0),
           let url = URL(string: urls[0]) {

            imageView.kf.setImage(with: url)
        }
        imageView.contentMode = .scaleAspectFill
        imageView.backgroundColor = UIColor(white: 1.0, alpha: 0.08)
        imageView.translatesAutoresizingMaskIntoConstraints = false

        let overlay = UIView()
        overlay.backgroundColor = UIColor.black.withAlphaComponent(0.55)
        overlay.translatesAutoresizingMaskIntoConstraints = false

        let nameLabel = UILabel()
        nameLabel.textColor = .white
        nameLabel.font = UIFont.systemFont(ofSize: 17, weight: .bold)
        nameLabel.numberOfLines = 1
        nameLabel.text = item.name
        nameLabel.translatesAutoresizingMaskIntoConstraints = false

        let descriptionLabel = UILabel()
        descriptionLabel.textColor = UIColor.white.withAlphaComponent(0.92)
        descriptionLabel.font = UIFont.systemFont(ofSize: 13, weight: .regular)
        descriptionLabel.numberOfLines = 3
        descriptionLabel.text = item.description ?? ""
        descriptionLabel.translatesAutoresizingMaskIntoConstraints = false

        card.addSubview(imageView)
        card.addSubview(overlay)
        overlay.addSubview(nameLabel)
        overlay.addSubview(descriptionLabel)

        NSLayoutConstraint.activate([
            imageView.topAnchor.constraint(equalTo: card.topAnchor),
            imageView.leadingAnchor.constraint(equalTo: card.leadingAnchor),
            imageView.trailingAnchor.constraint(equalTo: card.trailingAnchor),
            imageView.bottomAnchor.constraint(equalTo: card.bottomAnchor),

            overlay.leadingAnchor.constraint(equalTo: card.leadingAnchor),
            overlay.trailingAnchor.constraint(equalTo: card.trailingAnchor),
            overlay.bottomAnchor.constraint(equalTo: card.bottomAnchor),
            overlay.heightAnchor.constraint(greaterThanOrEqualToConstant: 90),

            nameLabel.topAnchor.constraint(equalTo: overlay.topAnchor, constant: 10),
            nameLabel.leadingAnchor.constraint(equalTo: overlay.leadingAnchor, constant: 12),
            nameLabel.trailingAnchor.constraint(equalTo: overlay.trailingAnchor, constant: -12),

            descriptionLabel.topAnchor.constraint(equalTo: nameLabel.bottomAnchor, constant: 4),
            descriptionLabel.leadingAnchor.constraint(equalTo: overlay.leadingAnchor, constant: 12),
            descriptionLabel.trailingAnchor.constraint(equalTo: overlay.trailingAnchor, constant: -12),
            descriptionLabel.bottomAnchor.constraint(equalTo: overlay.bottomAnchor, constant: -12)
        ])

        return card
    }
}
