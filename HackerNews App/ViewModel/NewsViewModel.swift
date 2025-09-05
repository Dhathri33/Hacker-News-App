//
//  NewsViewModel.swift
//  HackerNews App
//
//  Created by Dhathri Bathini on 9/4/25.
//

import CoreGraphics

class NewsViewModel {
    
    var newsList: [NewsDetails] = []
    
    var networkManager = NetworkManager.shared
    
    init()  {  }
    
    func getDataFromServer(closure: @escaping (() -> Void)) {
        networkManager.getData(from: Server.endPoint.rawValue) { [weak self] fetchedList in
                self?.newsList = fetchedList?.hits ?? []
                closure()
        }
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



