
import Foundation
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
