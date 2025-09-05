//
//  HackerNews_AppTests.swift
//  HackerNews AppTests
//
//  Created by Dhathri Bathini on 9/4/25.
//

import XCTest
@testable import HackerNews_App

final class HackerNews_AppTests: XCTestCase {
    
    var objDetailsViewModel: DetailsViewModel!
    var objNewsViewModel: NewsViewModel!
    var objUserDetailsViewModel: UserDetailsViewModel!
    
    override func setUpWithError() throws {
        objDetailsViewModel = DetailsViewModel(news: NewsDetails(id: "1", title: "Show HN: Draw a fish and watch it swim with the others", num_comments: 211, points: 813, url: "https://www.google.com", author: "hallak", created_at: "4 days ago"))
        objNewsViewModel = NewsViewModel()
        objUserDetailsViewModel = UserDetailsViewModel()
    }

    override func tearDownWithError() throws {
        objDetailsViewModel = nil
        objNewsViewModel = nil
        objUserDetailsViewModel = nil
    }
    
    func testGetTitle() {
        XCTAssertEqual(objDetailsViewModel.getTitle(), "Show HN: Draw a fish and watch it swim with the others")
    }
    
    func testGetAuthor() {
        XCTAssertEqual(objDetailsViewModel.getAuthor(), "hallak")
    }
    
    func testGetCreatedAt() {
        XCTAssertEqual(objDetailsViewModel.getCreatedAt(), "4 days ago")
    }
    
    func testGetPoints(){
        XCTAssertEqual(objDetailsViewModel.getPoints(), "813")
    }
    
    func testGetCommentsCount(){
        XCTAssertEqual(objDetailsViewModel.getCommentsCount(), "211")
    }
    
    // NewsViewModel
    
    func testGetNumberOfRows(){
        XCTAssertEqual(objNewsViewModel.getNumberOfRows(), 6)
    }
    
    func testGetNewsTitle(){
        XCTAssertEqual(objNewsViewModel.getNews(Row: 0).title, "Show HN: Draw a fish and watch it swim with the others")
    }
    
    func testGetNewsAuthor(){
        XCTAssertEqual(objNewsViewModel.getNews(Row: 0).author, "hallak")
    }
    
    func testGetRowHeight(){
        XCTAssertEqual(objNewsViewModel.getRowHeight(), 130)
    }
    
    // UserDetailsViewModel
    
    func testValidateIfUserExists(){
        XCTAssertEqual(objUserDetailsViewModel.validateValueifPresent("hallak"),true)
    }
    
    func testCheckLoginCredentials(){
        XCTAssertEqual(objUserDetailsViewModel.checkLoginCredentials(email: "hallak@gmail.com", password: "123456"),false)
    }
    
    func testValidateFormat(){
        XCTAssertEqual(objUserDetailsViewModel.validateFormat( "hallak@gmail.com"),true)
    }
    
    func testValidateLength(){
        XCTAssertEqual(objUserDetailsViewModel.validateLength( "hallak"),false)
    }
    
    func testValidateUser(){
        XCTAssertEqual(objUserDetailsViewModel.validateUser("Dhathri@gmail.com","123456"),false)
        XCTAssertEqual(objUserDetailsViewModel.validateUser("Dhathri@gmail.com","Dhathrii"), true)
    }
}
