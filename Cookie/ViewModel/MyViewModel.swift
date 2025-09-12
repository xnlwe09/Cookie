//
//  MyViewModel.swift
//  Cookie
//
//  Created by 신주희 on 9/11/25.
//
import Foundation

class MyViewModel {
    
    var numCount: Int = 10
    var state: Bool = true
    
    @objc func buttonTapped() {
        if state == false {
            state = true
        } else {
            numCount -= 1
            state = false
        }
    }
    
    @objc func loadTapped() {
        numCount = 10
        state = true
    }
}
