//
//  HomeViewController.swift
//  ShoppingApp
//
//  Created by Sevar Jafarli on 27.11.25.
//

import UIKit
import SnapKit

class HomeViewController: UIViewController {
    
    private lazy var categoryCollectionView: UICollectionView = {
        let layout = UICollectionViewFlowLayout()
        layout.minimumLineSpacing = 8
        layout.minimumInteritemSpacing = 8
        layout.scrollDirection = .horizontal
        layout.sectionInset = UIEdgeInsets(top: 8, left: 16, bottom: 8, right: 16)
        layout.estimatedItemSize = CGSize(width: 100, height: 40)
        
        let collectionView = UICollectionView(frame: .zero, collectionViewLayout: layout)
        collectionView.dataSource = self
        collectionView.delegate = self
        collectionView.showsHorizontalScrollIndicator = false
        collectionView.tag = 0
        collectionView.register(CategoryCell.self, forCellWithReuseIdentifier: CategoryCell.reuseIdentifier)
        return collectionView
    }()
    
    private lazy var productCollectionView: UICollectionView = {
        let layout = UICollectionViewFlowLayout()
        layout.scrollDirection = .vertical
        
        let spacing: CGFloat = 16
        let totalSpacing = spacing * 3
        let itemWidth = (view.frame.width - totalSpacing) / 2
        
        layout.minimumLineSpacing = spacing
        layout.minimumInteritemSpacing = spacing
        layout.itemSize = CGSize(width: itemWidth, height: itemWidth * 1.3)
        layout.sectionInset = UIEdgeInsets(top: 16, left: spacing, bottom: 16, right: spacing)
        
        let collectionView = UICollectionView(frame: .zero, collectionViewLayout: layout)
        collectionView.backgroundColor = .secondarySystemBackground.withAlphaComponent(0.7)
        collectionView.register(ProductCell.self, forCellWithReuseIdentifier: ProductCell.reuseIdentifier)
        collectionView.showsVerticalScrollIndicator = false
        collectionView.dataSource = self
        collectionView.delegate = self
        collectionView.tag = 1
        return collectionView
    }()
    
    
    
    
    private var categories: [String] {
        return Category.allCases.map { $0.displayName }
    }
    private let products = Product.sampleProducts

    private var selectedCategory: Category = .all
    private var filteredProduct: [Product] {
        if selectedCategory == .all {
            return products
        }else {
            return products.filter { $0.category == selectedCategory}
        }
        
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
        setupUI()
    }
    
    private func setupUI() {
        title = "Shop"
        navigationController?.navigationBar.prefersLargeTitles = true
        view.backgroundColor = .systemBackground

        addSubviews()
        setupConstarints()
    }
    
    
    private func addSubviews(){
        view.addSubview(categoryCollectionView)
        view.addSubview(productCollectionView)
    }
    
    private func setupConstarints(){
        categoryCollectionView.snp.makeConstraints { make in
            make.top.equalTo(view.safeAreaLayoutGuide)
            make.horizontalEdges.equalToSuperview()
            make.height.equalTo(54)
        }
        
        productCollectionView.snp.makeConstraints { make in
            make.top.equalTo(categoryCollectionView.snp.bottom)
            make.horizontalEdges.equalToSuperview()
            make.bottom.equalTo(view.safeAreaLayoutGuide)
        }
    }


}

extension HomeViewController: UICollectionViewDataSource {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        if collectionView.tag == 0 {
            return categories.count
        }
        return filteredProduct.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        
        if collectionView.tag == 0 {
            let cell = collectionView.dequeueReusableCell(withReuseIdentifier: CategoryCell.reuseIdentifier, for: indexPath) as? CategoryCell
            guard let cell else {return UICollectionViewCell()}
            let category = categories[indexPath.row]
            cell.configure(with: category)
            
            return cell
        }
        
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: ProductCell.reuseIdentifier, for: indexPath) as? ProductCell
        guard let cell else { return UICollectionViewCell() }
        
        let product = filteredProduct[indexPath.row]
        cell.configure(with: product)
        return cell
       
    }
    
    
}


extension HomeViewController: UICollectionViewDelegate {
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        if collectionView.tag == 0 {
            
            selectedCategory = Category.allCases[indexPath.row]
            productCollectionView.reloadData()
            return
        }
        if collectionView.tag == 1 {
            let product = filteredProduct[indexPath.row]
            let detailVC: ProductDetailViewController = ProductDetailViewController(product)
            navigationController?.present(detailVC, animated: true) 
        }
    }
}
