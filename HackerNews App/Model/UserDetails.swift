//
//  UserDetails.swift
//  HackerNews App
//
//  Created by Dhathri Bathini on 9/4/25.
//

struct UserDetails {
    let email: String
    let password: String
    
    static func sampleData() -> [UserDetails] {
        return [
            UserDetails(email: "Dhathri@gmail.com", password: "Dhathrii"),
            UserDetails(email: "Aditi@gmail.com", password: "Aditiiii"),
            UserDetails(email: "Sathvika@gmail.com", password: "Sathvikaa"),
            UserDetails(email: "Koushik@gmail.com", password: "Koushikk"),
            UserDetails(email: "Tejasv@gmail.com", password: "Tejasvvv")
        ]
    }
}
