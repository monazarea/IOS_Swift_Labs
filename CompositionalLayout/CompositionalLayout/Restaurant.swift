//
//  Product.swift
//  CompositionalLayout
//
//  Created by Mona Zarea on 01/05/2026.
//

import Foundation
struct Restaurant: Hashable {
    let id = UUID()
        let name: String
        let metadata: String
        let description: String
        let location: String
        let promo: String
        let imageName: String
}
