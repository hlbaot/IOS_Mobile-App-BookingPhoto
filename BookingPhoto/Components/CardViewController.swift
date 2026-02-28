//
//  CardViewController.swift
//  BookingPhoto
//
//  Created by Bảo Toàn on 3/2/26.
//

import UIKit

class CardViewController: UIViewController {
    
    // card package
    private let card: UIView = {
        let c = UIView()
        c.translatesAutoresizingMaskIntoConstraints = false
        return c
    }()

    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
    }
    
    private func setupUI(){
        addSubView()
        setupLayout()
    }
    
    private func addSubView(){
        
    }
    
    private func setupLayout(){
        
    }
    
}
