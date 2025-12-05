//
//  ProductDetailViewController.swift
//  ShoppingApp
//
//  Created by Əzi Cəbrayılov on 04.12.25.
//

import UIKit

class ProductDetailViewController: UIViewController {
    private let product: Product
    
    private let scrollView: UIScrollView = {
        let scroolView = UIScrollView()
        scroolView.showsVerticalScrollIndicator = false
        return scroolView
    }()
    
    private let contentView: UIView = {
        let view = UIView()
        return view
    }()

    
    private let contentStackView: UIStackView = {
        let stackView = UIStackView()
        stackView.axis = .vertical
        stackView.spacing = 16
        return stackView
    }()
    
    private let headerStackView: UIStackView = {
        let stackView = UIStackView()
        stackView.axis = .horizontal
        stackView.alignment = .center
        stackView.distribution = .fill
        stackView.spacing = 8
        return stackView
    }()
    
    private let headerLabel: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 20, weight: .bold)
        label.textColor = .black
        label.text = "Product Details"
        return label
    }()
    
    private let xButton: UIButton = {
        let button = UIButton(type: .system)
        button.setImage(UIImage(systemName: "xmark"), for: .normal)
        button.tintColor = .label
        return button
    }()
    
    private let productImageView: UIImageView = {
        let imageView = UIImageView()
        imageView.contentMode = .scaleAspectFill
        imageView.clipsToBounds = true
        return imageView
    }()
    
    private let namePriceStackView: UIStackView = {
        let stackView = UIStackView ()
        stackView.axis = .horizontal
        //stackView.alignment = .center
        stackView.alignment = .center
        stackView.distribution = .equalSpacing
        return stackView
    }()
    
    private let nameLabel: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 22, weight: .bold)
        label.textColor = .black
        label.numberOfLines = 2
        return label
    }()
    
    private let priceLabel: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 24, weight: .bold)
        label.textColor = .systemBlue
        return label
    }()
    
    private let ratingStackView: UIStackView = {
        let stack = UIStackView()
        stack.axis = .horizontal
        stack.spacing = 6
        return stack
    }()

    private let starImageView: UIImageView = {
        let imageView = UIImageView(image: UIImage(systemName: "star.fill"))
        imageView.tintColor = .systemYellow
        return imageView
    }()

    private let ratingLabel: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 16, weight: .semibold)
        label.textColor = .label
        return label
    }()
    
    private let spacerView: UIView = {
        let view = UIView()
        return view
    }()

    private let reviewLabel: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 14)
        label.textColor = .secondaryLabel
        return label
    }()
    
    private let descriptionTitleLabel: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 16, weight: .semibold)
        label.textColor = .label
        label.text = "Description"
        return label
    }()

    private let descriptionTextLabel: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 15)
        label.textColor = .secondaryLabel
        label.numberOfLines = 0
        return label
    }()

    private let categoryLabel: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 15, weight: .semibold)
        label.textColor = .label
        return label
    }()

    private let stockLabel: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 15, weight: .semibold)
        label.textColor = .label
        return label
    }()
    
    private let buttonStackView: UIStackView = {
        let stackView = UIStackView()
        stackView.axis = .vertical
        stackView.spacing = 10
        return stackView
    }()
    
    private let addToCardButton: UIButton = {
        let button = UIButton(type: .system)
        button.setTitle("Add to Cart", for: .normal)
        button.setTitleColor(.white, for: .normal)
        button.backgroundColor = .systemBlue
        button.layer.cornerRadius = 10
        return button
    }()
    
    private let cancelButton: UIButton = {
        let button = UIButton(type: .system)
        button.setTitle("Cancel", for: .normal)
        button.backgroundColor = .secondarySystemBackground
        button.layer.cornerRadius = 10
        button.setTitleColor(.black, for: .normal)
        return button
    }()


    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        configure()
    }
    
    init(_ product: Product) {
        self.product = product
        super.init(nibName: nil, bundle: nil)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    
    private func setupUI(){
        view.backgroundColor = .systemBackground
        addSubviews()
        setupConstraints()
        setupActions()
    }
    
    
    private func addSubviews() {
        [headerLabel, xButton].forEach(headerStackView.addArrangedSubview)
        [nameLabel, priceLabel].forEach(namePriceStackView.addArrangedSubview)
        [starImageView ,ratingLabel, reviewLabel, spacerView].forEach(ratingStackView.addArrangedSubview)
        
        [addToCardButton, cancelButton].forEach(buttonStackView.addArrangedSubview(_:))
        [namePriceStackView, ratingStackView, descriptionTitleLabel, descriptionTextLabel, categoryLabel, stockLabel].forEach(contentStackView.addArrangedSubview)
        
        contentView.addSubview(productImageView)
        contentView.addSubview(contentStackView)
        scrollView.addSubview(contentView)
        view.addSubview(headerStackView)
        view.addSubview(scrollView)
        view.addSubview(buttonStackView)
    }

    private func setupConstraints() {
        
        headerStackView.snp.makeConstraints { make in
            make.top.equalTo(view.safeAreaLayoutGuide).offset(20)
            make.leading.trailing.equalToSuperview().inset(16)
        
        }
        
        scrollView.snp.makeConstraints { make in
            //make.edges.equalTo(view.safeAreaLayoutGuide)
            make.top.equalTo(headerStackView.snp.bottom).offset(10)
            make.leading.trailing.equalToSuperview()
            make.bottom.equalTo(buttonStackView.snp.top).offset(-10)
        }
        
        contentView.snp.makeConstraints { make in
            make.edges.equalToSuperview()
            make.width.equalToSuperview()
        }
        
        productImageView.snp.makeConstraints { make in
            make.height.equalTo(250)

            
            make.leading.trailing.top.equalToSuperview()
//            make.leading.trailing.equalToSuperview()
//            make.top.equalTo(headerStackView.snp.bottom).offset(20)
        }
        
        contentStackView.snp.makeConstraints { make in
            make.leading.trailing.bottom.equalToSuperview().inset(16)
            make.top.equalTo(productImageView.snp.bottom).offset(10)
        }
        
        starImageView.snp.makeConstraints { make in
            make.width.height.equalTo(16)
        }
        
        buttonStackView.snp.makeConstraints { make in
            make.bottom.equalTo(view.safeAreaLayoutGuide).inset(20)
            make.leading.trailing.equalToSuperview().inset(16)
            //make.trailing.equalToSuperview().inset(16)
        }
        addToCardButton.snp.makeConstraints { make in
            make.height.equalTo(50)
        }
        
        cancelButton.snp.makeConstraints { make in
            make.height.equalTo(50)
        }
    }
    
    func configure() {
        productImageView.image = UIImage(named: product.imageName)
        nameLabel.text = product.name
        priceLabel.text = product.formattedPrice
        ratingLabel.text = "\(product.rating)"
        reviewLabel.text = "(\(product.reviewCount) reviews)"
        descriptionTextLabel.text = product.description
        categoryLabel.text = "Category: \(product.category.displayName)"
        stockLabel.text = "In Stock: \(product.inStock ? "Yes" : "No")"
        
    }
    
    private func setupActions() {
        xButton.addTarget(self, action: #selector(closeButtonTapped), for: .touchUpInside)
        cancelButton.addTarget(self, action: #selector(closeButtonTapped), for: .touchUpInside)
        addToCardButton.addTarget(self, action: #selector(addToCartTapped), for: .touchUpInside)

    }
    @objc private func addToCartTapped() {
        print("Button tapped!")
    }
    
    @objc private func closeButtonTapped() {
        dismiss(animated: true)
    }
}
