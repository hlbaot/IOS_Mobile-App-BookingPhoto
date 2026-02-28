//
//  InterfaceLogin.swift
//  BookingPhoto
//
//  Created by Bảo Toàn on 3/1/26.
//

import Foundation

struct LoginRequest: Codable {
    let email: String
    let password: String
}

struct LoginResponse: Codable {
    let token: String
    let email: String
}

