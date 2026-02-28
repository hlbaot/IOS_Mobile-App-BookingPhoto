//
//  InterfaceRegister.swift
//  BookingPhoto
//
//  Created by Bảo Toàn on 3/1/26.
//

import Foundation

struct SignUpRequest : Codable {
    let email: String
    //let password: String
    //let confirmPassword: String
}

struct SignUpReqOTP : Codable {
    let email: String
    let password: String
    let otp: String
}
