//
//  CartViewController.swift
//  ShoppingApp
//
//  Created by Aysel Heydarova on 28.11.25.
//

import UIKit

class CartViewController: UIViewController {
    private var products: [Product] = Product.sampleProducts.prefix(2).map { $0 }
    private var quantitities: [Int] = [1, 1] //bu yazilisi basa dusmedim
    
    private let emptyView: UIView = {
        let view = UIView()
        return view
    }()
    
    private let emptyIconImageView: UIImageView = {
        let imageView = UIImageView()
        imageView.image = UIImage(systemName: "bag")
        imageView.tintColor = .secondarySystemBackground
        imageView.contentMode = .scaleAspectFit
        return imageView
    }()
    
    private let emptyTitleLabel: UILabel = {
        let label = UILabel()
        label.text = "Your cart is empty"
        label.font = .systemFont(ofSize: 20, weight: .semibold)
        label.textColor = .label
        label.textAlignment = .center
        return label
    }()
    
    private let emptyMessageLabel: UILabel = {
        let label = UILabel()
        label.text = "Start shopping to add items to your cart"
        label.font = .systemFont(ofSize: 15)
        label.textColor = .secondaryLabel
        label.textAlignment = .center
        label.numberOfLines = 0
        return label
    }()
    
    private lazy var tableView: UITableView = {
        let talbeView = UITableView()
        talbeView.register(CartItemViewCell.self, forCellReuseIdentifier: CartItemViewCell.reuseIdentifier)
        talbeView.dataSource = self
        //talbeView.delegate = self
        return talbeView
    }()
    
    private let footerView: UIView = {
        let view = UIView()
        view.backgroundColor = .systemBackground
        return view
    }()
    
    private let totalLabel: UILabel = {
        let label = UILabel()
        label.text = "Total"
        label.font = .systemFont(ofSize: 18, weight: .semibold)
        return label
    }()

    private let totalPriceLabel: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 24, weight: .bold)
        label.textColor = .systemBlue
        label.textAlignment = .right
        return label
    }()
    
    private let checkoutButton: UIButton = {
        let button = UIButton(type: .system)
        button.setTitle("Checkout", for: .normal)
        button.setTitleColor(.white, for: .normal)
        button.backgroundColor = .systemBlue
        button.layer.cornerRadius = 12
        button.titleLabel?.font = .systemFont(ofSize: 18, weight: .semibold)
        return button
    }()

    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
    }
    
    private func setupUI() {
        title = "Cart (\(products.count))"
        navigationController?.navigationBar.prefersLargeTitles = true
        view.backgroundColor = .systemBackground

        addSubviews()
        setupConstarints()
        updateUI()
        calculateTotal()

    }
    
    
    
    private func addSubviews() {
        [emptyIconImageView, emptyTitleLabel, emptyMessageLabel].forEach(emptyView.addSubview)
        
        [totalLabel, totalPriceLabel, checkoutButton].forEach(footerView.addSubview)
        view.addSubview(emptyView)
        [tableView, footerView].forEach(view.addSubview)
        //view.addSubview(tableView)
    }
    
    private func setupConstarints() {
        emptyView.snp.makeConstraints { make in
            make.center.equalToSuperview()
            make.leading.trailing.equalToSuperview().inset(40)
        }
        
        emptyIconImageView.snp.makeConstraints { make in
            make.top.equalToSuperview()
            make.centerX.equalToSuperview()
            make.width.height.equalTo(100)
        }
        
        emptyTitleLabel.snp.makeConstraints { make in
            make.top.equalTo(emptyIconImageView.snp.bottom).offset(20)
            make.leading.trailing.equalToSuperview()
        }
        
        emptyMessageLabel.snp.makeConstraints { make in
            make.top.equalTo(emptyTitleLabel.snp.bottom).offset(8)
            make.leading.trailing.equalToSuperview()
            make.bottom.equalToSuperview()
        }
        
        footerView.snp.makeConstraints { make in
            make.leading.trailing.bottom.equalTo(view.safeAreaLayoutGuide)
            make.height.equalTo(120)
        }
        
        totalLabel.snp.makeConstraints { make in
            make.leading.equalToSuperview().offset(20)
            make.top.equalToSuperview().offset(16)
        }
        
        totalPriceLabel.snp.makeConstraints { make in
            make.trailing.equalToSuperview().inset(20)
            make.centerY.equalTo(totalLabel)
        }
        
        checkoutButton.snp.makeConstraints { make in
            make.leading.trailing.equalToSuperview().inset(20)
            make.top.equalTo(totalLabel.snp.bottom).offset(16)
            //make.height.equalTo(50)
        }
    
//      tableView.snp.makeConstraints { make in
//                    make.edges.equalTo(view.safeAreaLayoutGuide)
//      }
        
        tableView.snp.makeConstraints { make in
            //make.top.leading.trailing.equalToSuperview().inset(20)
            make.top.leading.trailing.equalTo(view.safeAreaLayoutGuide)
            make.bottom.equalTo(footerView.snp.top)
        }

    }
    private func calculateTotal() {
        var total: Double = 0
        for i in 0..<products.count {
            total += products[i].price * Double(quantitities[i])
        }
        totalPriceLabel.text = "$\(String(format: "%.2f", total))"
    }

    private func updateTitle() {
        title = "Cart (\(products.count))"
    }
    
    private func updateUI() {
        if products.isEmpty {
            emptyView.isHidden = false
            tableView.isHidden = true
            footerView.isHidden = true
        } else {
            emptyView.isHidden = true
            tableView.isHidden = false
            footerView.isHidden = false
        }
    }
    
    var onAddToCart: ((Product) -> Void)?

}


extension CartViewController: UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return products.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: CartItemViewCell.reuseIdentifier, for: indexPath) as? CartItemViewCell
        guard let cell else { return UITableViewCell()}
        let product = products[indexPath.row]
        let quantity = quantitities[indexPath.row]
        cell.configure(with: product, quantity: quantity)
        
        cell.onPlusTaped = { [weak self ] in
            guard let self else { return }
            self.quantitities[indexPath.row] += 1
            self.tableView.reloadRows(at: [indexPath], with: .automatic)
            self.calculateTotal()
            self.updateTitle()
        }
        
        cell.onMinusTapped = { [weak self ] in
            guard let self else { return }
            self.quantitities[indexPath.row] -= 1
            self.tableView.reloadRows(at: [indexPath], with: .automatic)
            self.calculateTotal()
            self.updateTitle()
            tableView.reloadData()
        }
        
        cell.onMinusTapped = { [weak self ] in
            guard let self else { return }
            if self.quantitities[indexPath.row] > 1 {
                self.quantitities[indexPath.row] -= 1
                self.tableView.reloadRows(at: [indexPath], with: .automatic)
                self.calculateTotal()
                updateUI()
                updateTitle()
                calculateTotal()
                tableView.reloadData()
            } else {
                self.products.remove(at: indexPath.row)
                self.quantitities.remove(at: indexPath.row)
                self.tableView.deleteRows(at: [indexPath], with: .fade)
                self.updateTitle()
                self.updateUI()
                self.calculateTotal()
                tableView.reloadData()
            }
        }
        cell.onRemoveTspped = { [weak self] in
            guard let self = self else { return }
            self.products.remove(at: indexPath.row)
            self.quantitities.remove(at: indexPath.row)
            self.tableView.deleteRows(at: [indexPath], with: .fade)
            self.updateTitle()
            self.updateUI()
            self.calculateTotal()
            tableView.reloadData()
        }
        return cell
    }
}

//extension CartViewController: UITableViewDelegate {
//    
//}
