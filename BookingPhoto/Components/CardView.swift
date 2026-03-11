import UIKit
import Kingfisher

final class CardView: UIView {
    var onTap: (() -> Void)?

    private let imageView = UIImageView()
    private let overlay = UIView()
    private let nameLabel = UILabel()
    private let descriptionLabel = UILabel()

    override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
        setupTapDetailPkg()
    }

    required init?(coder: NSCoder) {
        super.init(coder: coder)
        setupUI()
        setupTapDetailPkg()
    }

    func configure(item: Package) {
        nameLabel.text = item.name
        descriptionLabel.text = item.description 

        if let firstUrl = item.imageUrls?.first, let url = URL(string: firstUrl) {
            imageView.kf.setImage(with: url)
        } else {
            imageView.image = nil
        }
    }

    private func setupUI() {
        backgroundColor = UIColor(white: 1.0, alpha: 0.12)
        layer.cornerRadius = 14
        clipsToBounds = true
        translatesAutoresizingMaskIntoConstraints = false
        widthAnchor.constraint(equalToConstant: 250).isActive = true
        heightAnchor.constraint(equalToConstant: 300).isActive = true

        imageView.contentMode = .scaleAspectFill
        imageView.backgroundColor = UIColor(white: 1.0, alpha: 0.08)
        imageView.translatesAutoresizingMaskIntoConstraints = false

        overlay.backgroundColor = UIColor.black.withAlphaComponent(0.55)
        overlay.translatesAutoresizingMaskIntoConstraints = false

        nameLabel.textColor = .white
        nameLabel.font = UIFont.systemFont(ofSize: 17, weight: .bold)
        nameLabel.numberOfLines = 1
        nameLabel.translatesAutoresizingMaskIntoConstraints = false

        descriptionLabel.textColor = UIColor.white.withAlphaComponent(0.92)
        descriptionLabel.font = UIFont.systemFont(ofSize: 13, weight: .regular)
        descriptionLabel.numberOfLines = 3
        descriptionLabel.translatesAutoresizingMaskIntoConstraints = false

        addSubview(imageView)
        addSubview(overlay)
        overlay.addSubview(nameLabel)
        overlay.addSubview(descriptionLabel)

        NSLayoutConstraint.activate([
            imageView.topAnchor.constraint(equalTo: topAnchor),
            imageView.leadingAnchor.constraint(equalTo: leadingAnchor),
            imageView.trailingAnchor.constraint(equalTo: trailingAnchor),
            imageView.bottomAnchor.constraint(equalTo: bottomAnchor),

            overlay.leadingAnchor.constraint(equalTo: leadingAnchor),
            overlay.trailingAnchor.constraint(equalTo: trailingAnchor),
            overlay.bottomAnchor.constraint(equalTo: bottomAnchor),
            overlay.heightAnchor.constraint(greaterThanOrEqualToConstant: 90),

            nameLabel.topAnchor.constraint(equalTo: overlay.topAnchor, constant: 10),
            nameLabel.leadingAnchor.constraint(equalTo: overlay.leadingAnchor, constant: 12),
            nameLabel.trailingAnchor.constraint(equalTo: overlay.trailingAnchor, constant: -12),

            descriptionLabel.topAnchor.constraint(equalTo: nameLabel.bottomAnchor, constant: 4),
            descriptionLabel.leadingAnchor.constraint(equalTo: overlay.leadingAnchor, constant: 12),
            descriptionLabel.trailingAnchor.constraint(equalTo: overlay.trailingAnchor, constant: -12),
            descriptionLabel.bottomAnchor.constraint(equalTo: overlay.bottomAnchor, constant: -12)
        ])
    }

    private func setupTapDetailPkg() {
        let tap = UITapGestureRecognizer(target: self, action: #selector(handleTap))
        addGestureRecognizer(tap)
        isUserInteractionEnabled = true
    }

    @objc private func handleTap() {
        onTap?()
    }
}
