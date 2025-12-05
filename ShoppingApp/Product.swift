//
//  Product.swift
//  ShoppingApp
//
//  Created by Sevar Jafarli on 27.11.25.
//

import Foundation

import UIKit

enum Category: String, CaseIterable {
    case all
    case electronics
    case home
    case fashion
    case sports
    
    var displayName: String {
        switch self {
        case .all:
            return "All"
        case .electronics:
            return "Electronics"
        case .home:
            return "Home"
        case .fashion:
            return "Fashion"
        case .sports:
            return "Sports"
        }
    }
}

struct Product {
    let id: String
    let name: String
    let price: Double
    let rating: Double
    let reviewCount: Int
    let category: Category
    let description: String
    let inStock: Bool
    let imageName: String
    
    var formattedPrice: String {
        return "$\(String(format: "%.2f", price))"
    }
}

extension Product {
    static let sampleProducts: [Product] = [
        Product(
            id: "1",
            name: "MacBook Pro 14",
            price: 1999.0,
            rating: 4.8,
            reviewCount: 241,
            category: .electronics,
            description: "M3 Pro chip with a 14-inch Liquid Retina XDR display and 18-hour battery life.",
            inStock: true,
            imageName: "macbook"
        ),
        Product(
            id: "2",
            name: "AirPods Pro",
            price: 249.0,
            rating: 4.6,
            reviewCount: 610,
            category: .electronics,
            description: "Active Noise Cancellation with Adaptive Transparency for immersive sound.",
            inStock: true,
            imageName: "airpods"
        ),
        Product(
            id: "3",
            name: "Studio Headphones",
            price: 349.0,
            rating: 4.4,
            reviewCount: 95,
            category: .electronics,
            description: "Over-ear studio cans with planar magnetic drivers for precise audio.Over-ear studio cans with planar magnetic drivers for precise audio.Over-ear studio cans with planar magnetic drivers for precise audio.Over-ear studio cans with planar magnetic drivers for precise audio.Over-ear studio cans with planar magnetic drivers for precise audio.Over-ear studio cans with planar magnetic drivers for precise audio. audio.Over-ear studio cans with planar magnetic drivers for precise audio.Over-ear studio cans with planar magnetic drivers for precise audio.Over-ear studio cans with planar magnetic drivers for precise audio.Over-ear studio cans with planar magnetic drivers for precise audio. audio.Over-ear studio cans with planar magnetic drivers for precise audio.Over-ear studio cans with planar magnetic drivers for precise audio.Over-ear studio cans with planar magnetic drivers for precise audio.Over-ear studio cans with planar magnetic drivers for precise audio. audio.Over-ear studio cans with planar magnetic drivers for precise audio.Over-ear studio cans with planar magnetic drivers for precise audio.Over-ear studio cans with planar magnetic drivers for precise audio.Over-ear studio cans with planar magnetic drivers for precise audio.",
            inStock: true,
            imageName: "headphones"
        ),
        Product(
            id: "4",
            name: "Pixel 9 Pro",
            price: 1099.0,
            rating: 4.7,
            reviewCount: 128,
            category: .electronics,
            description: "Google Tensor-powered flagship with pro-level camera features.",
            inStock: true,
            imageName: "phone"
        ),
        Product(
            id: "5",
            name: "4K OLED TV",
            price: 1499.0,
            rating: 4.5,
            reviewCount: 352,
            category: .electronics,
            description: "65-inch OLED panel with Dolby Vision IQ and HDMI 2.1 support.",
            inStock: true,
            imageName: "tv"
        ),
        Product(
            id: "6",
            name: "PlayStation 5",
            price: 499.0,
            rating: 4.9,
            reviewCount: 980,
            category: .electronics,
            description: "Next-gen console delivering 4K gaming with ultra-fast SSD storage.",
            inStock: true,
            imageName: "ps"
        ),
        Product(
            id: "7",
            name: "Eclipse Smartwatch",
            price: 329.0,
            rating: 4.3,
            reviewCount: 204,
            category: .electronics,
            description: "AMOLED display, ECG tracking, and 7-day battery life.",
            inStock: true,
            imageName: "watch"
        ),
        Product(
            id: "8",
            name: "KitchenPro Mixer",
            price: 189.0,
            rating: 4.4,
            reviewCount: 87,
            category: .home,
            description: "Multi-speed stand mixer with stainless steel bowl and dough hook.",
            inStock: true,
            imageName: "mixer"
        ),
        Product(
            id: "9",
            name: "Cordless Vacuum",
            price: 259.0,
            rating: 4.2,
            reviewCount: 143,
            category: .home,
            description: "Lightweight cordless vacuum with HEPA filtration and 60-min runtime.",
            inStock: true,
            imageName: "vacuumcleaner"
        ),
        Product(
            id: "10",
            name: "Memory Foam Mat",
            price: 59.0,
            rating: 4.1,
            reviewCount: 63,
            category: .home,
            description: "Plush, quick-drying bath mat with non-slip backing.",
            inStock: true,
            imageName: "mat"
        ),
        Product(
            id: "11",
            name: "Silk Midi Dress",
            price: 139.0,
            rating: 4.5,
            reviewCount: 54,
            category: .fashion,
            description: "Flowy silk silhouette with adjustable straps and hidden pockets.",
            inStock: true,
            imageName: "dress"
        ),
        Product(
            id: "12",
            name: "Tech Shell Jacket",
            price: 189.0,
            rating: 4.7,
            reviewCount: 112,
            category: .fashion,
            description: "Waterproof, windproof shell with breathable mesh lining.",
            inStock: true,
            imageName: "jacket"
        ),
        Product(
            id: "13",
            name: "Denim Taper Fit",
            price: 89.0,
            rating: 4.3,
            reviewCount: 201,
            category: .fashion,
            description: "Stretch denim with tapered leg and reinforced stitching.",
            inStock: true,
            imageName: "jeans"
        ),
        Product(
            id: "14",
            name: "Velocity Runner",
            price: 129.0,
            rating: 4.6,
            reviewCount: 310,
            category: .fashion,
            description: "Lightweight running shoe with responsive foam cushioning.",
            inStock: true,
            imageName: "sneaker"
        ),
        Product(
            id: "15",
            name: "Everyday Tee",
            price: 35.0,
            rating: 4.4,
            reviewCount: 78,
            category: .fashion,
            description: "Organic cotton crew neck with pre-shrunk finish.",
            inStock: true,
            imageName: "tshirt"
        ),
        Product(
            id: "16",
            name: "Official Basketball",
            price: 79.0,
            rating: 4.8,
            reviewCount: 188,
            category: .sports,
            description: "Indoor/outdoor composite leather with pro grip channels.",
            inStock: true,
            imageName: "ball"
        ),
        Product(
            id: "17",
            name: "Match Football",
            price: 95.0,
            rating: 4.5,
            reviewCount: 144,
            category: .sports,
            description: "Thermo-bonded panels for consistent flight and durability.",
            inStock: true,
            imageName: "football"
        )
    ]
}
