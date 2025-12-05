//
//  CartItemViewCell.swift
//  ShoppingApp
//
//  Created by Əzi Cəbrayılov on 05.12.25.
//

import UIKit
import SnapKit

class CartItemViewCell: UITableViewCell {

    static let reuseIdentifier = String(describing: CartItemViewCell.self)
    
    private let productImageView: UIImageView = {
        let imageView = UIImageView()
        imageView.contentMode = .scaleAspectFit
        imageView.clipsToBounds = true
        imageView.layer.cornerRadius = 10
        imageView.backgroundColor = .secondarySystemBackground
        return imageView
    }()
    
    private let nameLabel: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 16, weight: .semibold)
        label.numberOfLines = 2
        return label
    }()
    
    private let priceLabel: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 14)
        label.textColor = .secondaryLabel
        return label
    }()

    private let minusButton: UIButton = {
        let button = UIButton(type: .system)
        button.setTitle("−", for: .normal)
        button.titleLabel?.font = .systemFont(ofSize: 20, weight: .medium)
        button.backgroundColor = .systemGray6
        button.layer.cornerRadius = 4
        return button
    }()
    
    private let quantityLabel: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 15)
        label.textAlignment = .center
        return label
    }()
    
    private let plusButton: UIButton = {
        let button = UIButton(type: .system)
        button.setTitle("+", for: .normal)
        button.titleLabel?.font = .systemFont(ofSize: 20, weight: .medium)
        button.backgroundColor = .systemGray6
        button.layer.cornerRadius = 4
        return button
    }()
    
    private let removeButton: UIButton = {
        let button = UIButton(type: .system)
        button.setImage(UIImage(systemName: "xmark"), for: .normal)
        button.tintColor = .systemRed
        return button
    }()
    
    private let totalPriceLabel: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 16, weight: .bold)
        label.textAlignment = .right
        return label
    }()
    
    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        setupUI()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    
    private func setupUI() {
        addSubviews()
        setupConstraints()
        setupActions()
    }
    
    private func addSubviews(){
        [productImageView, nameLabel, priceLabel, minusButton, quantityLabel, plusButton, removeButton, totalPriceLabel].forEach(contentView.addSubview)
    }
    
    private func setupConstraints(){
        productImageView.snp.makeConstraints { make in
            make.leading.equalToSuperview().offset(16)
            make.top.equalToSuperview().offset(16)
            make.width.height.equalTo(70)
            make.bottom.lessThanOrEqualToSuperview().inset(12)  //?

        }
        
        removeButton.snp.makeConstraints { make in
            make.top.trailing.equalToSuperview().inset(12)
            make.width.height.equalTo(20)
        }
        
        nameLabel.snp.makeConstraints { make in
            make.leading.equalTo(productImageView.snp.trailing).offset(12)
            make.top.equalTo(productImageView)
            make.trailing.equalTo(removeButton.snp.leading).offset(4)
        }
        
        priceLabel.snp.makeConstraints { make in
            make.leading.equalTo(nameLabel)
            make.top.equalTo(nameLabel.snp.bottom).offset(4)
        }
        
        minusButton.snp.makeConstraints { make in
            make.top.equalTo(priceLabel.snp.bottom).offset(10)
            make.leading.equalTo(nameLabel)
            make.bottom.equalToSuperview().inset(16)
            make.width.height.equalTo(28)
        }
        
        quantityLabel.snp.makeConstraints { make in
            make.leading.equalTo(minusButton.snp.trailing).offset(12)
            make.centerY.equalTo(minusButton)
            make.width.equalTo(30)
        }
        
        plusButton.snp.makeConstraints { make in
            make.leading.equalTo(quantityLabel.snp.trailing).offset(12)
            make.centerY.equalTo(minusButton)
            make.width.height.equalTo(28)
        }
        
        totalPriceLabel.snp.makeConstraints { make in
            make.trailing.equalTo(removeButton)
            make.centerY.equalTo(minusButton)
        }
    }
    
    func configure(with product: Product, quantity: Int) {
        productImageView.image = UIImage(named: product.imageName)
        nameLabel.text = product.name
        priceLabel.text = product.formattedPrice
        quantityLabel.text = "\(quantity)"
        
        let total = product.price * Double(quantity)
        totalPriceLabel.text = "$\(String(format: "%.2f", total))"
    }
    
    override func prepareForReuse() {
        super.prepareForReuse()
        productImageView.image = nil
        nameLabel.text = nil
        priceLabel.text = nil
        quantityLabel.text = nil
        totalPriceLabel.text = nil
    }
    
    var onPlusTaped: (() -> Void)?
    var onMinusTapped: (() -> Void)?
    var onRemoveTspped: (() -> Void)?
    
    private func setupActions() {
        plusButton.addTarget(self, action: #selector(handlePlusTapped), for: .touchUpInside)
        minusButton.addTarget(self, action: #selector(handleMinusTapped), for: .touchUpInside)
        removeButton.addTarget(self, action: #selector(handleRemoveTapped), for: .touchUpInside)
    }
    
    @objc private func handlePlusTapped(){
        onPlusTaped?()
    }
    
    @objc private func handleMinusTapped() {
        onMinusTapped?()
    }
    
    @objc private func handleRemoveTapped(){
        onRemoveTspped?()
    }
}
