//
//  DetailsViewModel.swift
//  HackerNews App
//
//  Created by Dhathri Bathini on 9/4/25.
//

class DetailsViewModel {

    let news: NewsDetails
    
    init(news: NewsDetails) {
        self.news = news
    }
    
    func getTitle() -> String {
        return news.title ?? "Unknown"
    }
    
    func getAuthor() -> String {
        return news.author ?? "Unknown"
    }
    
    func getCreatedAt() -> String {
        return news.created_at ?? "Unknown"
    }
    
    func getPoints() -> String {
        return "\(news.points ?? 0)"
    }
    
    func getCommentsCount() -> String {
        return "\(news.num_comments ?? 0)"
    }
}
