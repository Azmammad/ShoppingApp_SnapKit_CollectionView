//
//  CategoryCell.swift
//  ShoppingApp
//
//  Created by Əzi Cəbrayılov on 04.12.25.
//

import UIKit
import SnapKit

class CategoryCell: UICollectionViewCell {
    
    static let reuseIdentifier = String(describing: CategoryCell.self)
    
    private let containerView: UIView = {
        let view = UIView()
        view.backgroundColor = .systemGray6
        view.layer.cornerRadius = 16
        view.clipsToBounds = true
        return view
    }()
    
    private let titleLabel: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 14, weight: .medium)
        label.numberOfLines = 0
        label.textAlignment = .center
        return label
    }()
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    private func setupUI() {
        addSubivews()
        setupConstraints()
    }
    
    private func addSubivews() {
        containerView.addSubview(titleLabel)
        contentView.addSubview(containerView)
    }
    
    private func setupConstraints() {
        containerView.snp.makeConstraints { make in
            make.edges.equalToSuperview()
        }
        
        titleLabel.snp.makeConstraints { make in
            make.verticalEdges.equalToSuperview().inset(8)
            make.horizontalEdges.equalToSuperview().inset(16)
        }
    }
    func configure(with title: String){
        titleLabel.text = title
    }
    
    override func prepareForReuse() {
        super.prepareForReuse()
        titleLabel.text = nil
    }
    
    override var isSelected: Bool {
        didSet {
            UIView.animate(withDuration: 0.25) {
                self.containerView.backgroundColor = self.isSelected ? .systemBlue : .secondarySystemBackground
                self.titleLabel.textColor = self.isSelected ? .white : .label
                self.containerView.transform = self.isSelected ? CGAffineTransform(scaleX: 1.05, y: 1.05) : .identity
            }
        }
    }
}
