//
//  NewsViewModel.swift
//  HackerNews App
//
//  Created by Dhathri Bathini on 9/4/25.
//

import CoreGraphics

class NewsViewModel {
    
    var newsList: [NewsDetails] = []
    
    init() {
        newsList = NewsDetails.sampleData()
    }

    func getNumberOfRows() -> Int {
        return newsList.count
    }
    
    func getNews(Row: Int) -> NewsDetails {
        return newsList[Row]
    }
    
    func getRowHeight() -> CGFloat {
        return 130
    }
}



