//
//  DetailsViewController.swift
//  HackerNews App
//
//  Created by Dhathri Bathini on 9/4/25.
//

import UIKit

class DetailsViewController: UIViewController {
    
    //MARK: Properties
    
    var titleLabel = UILabel()
    var metaLabel  = UILabel()
    var detailsViewModel: DetailsViewModel!
    
    init(news: NewsDetails) {
        self.detailsViewModel = DetailsViewModel(news: news)
        super.init(nibName: nil, bundle: nil)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    //MARK: View Lifecycle Methods
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        bindData()
    }
}

//MARK: Helper functions

extension DetailsViewController {
    func setupUI() {
        view.backgroundColor = .black
        title = "News Details"

        titleLabel.font = UIFont(name: "TimesNewRomanPS-BoldMT", size: 26)
        titleLabel.textColor = .white
        titleLabel.numberOfLines = 0

        metaLabel.font = UIFont.systemFont(ofSize: 14)
        metaLabel.textColor = .lightGray
        metaLabel.numberOfLines = 0

        let stack = UIStackView(arrangedSubviews: [titleLabel, metaLabel])
        stack.axis = .vertical
        stack.spacing = 12
        stack.translatesAutoresizingMaskIntoConstraints = false
        
        view.addSubview(stack)
        NSLayoutConstraint.activate([
            stack.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 24),
            stack.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 24),
            stack.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -24),
        ])
    }

    func bindData() {
        titleLabel.text = detailsViewModel.getTitle()
        metaLabel.text = [detailsViewModel.getAuthor(),
                          detailsViewModel.getCreatedAt()]
            .filter { !$0.isEmpty }
            .joined(separator: "  •  ")
        metaLabel.text?.append("\n\n\n")
        metaLabel.text?.append("Here comes more information about the article...")
    }
    
}
