//
//  UserDetailsViewModel.swift
//  HackerNews App
//
//  Created by Dhathri Bathini on 9/4/25.
//

import UIKit

class UserDetailsViewModel {

    var userList: [UserDetails] = []
    
    init() {
        userList = UserDetails.sampleData()
    }
    
    func checkLoginCredentials(email: String, password: String) -> Bool {
        userList.contains { $0.email == email && $0.password == password }
    }
    
    func validateValueifPresent(_ field: String) -> Bool{
        if field.isEmpty {
            return false
        }
        return true
    }
    
    //MARK: Validate the email format
    
    func validateFormat(_ email: String) -> Bool {
        return email.lowercased().hasSuffix("@gmail.com")
    }
    
    //MARK: Validate the length
    
    func validateLength(_ password: String) -> Bool {
        if password.count < 8 {
            return false
        }
        return true
    }
    
    //MARK: Validate User
    
    func validateUser(_ email: String, _ password: String) -> Bool {
        if ((!validateValueifPresent(email)) && (!validateValueifPresent(password))) {
            print("Enter one of the missing fields")
            return false
        }
        else if !validateFormat(email) {
            print("Email must be in the format of username@gmail.com")
            return false
        }
        else if !validateLength(password) {
            print("Password must be at least 8 characters long")
            return false
        }
        else {
            return true
        }
    }
}
