//
//  InterfacePackage.swift
//  BookingPhoto
//
//  Created by Bảo Toàn on 2/2/26.
//

import Foundation
//equatable so sánh 2 object có đổi không tránh reload không cần thiết
// Identifiable gán cái id duy nhất để phân biệt
struct Package: Codable, Equatable{
    let id: Int
    let name: String
    let price: Double
    let description: String?
    let imageUrls: [String]?
}

struct formBooking : Codable{
    let bookTime: String
    let location: String
    let message: String?
}
