//
//  DetailsViewModel.swift
//  HackerNews App
//
//  Created by Dhathri Bathini on 9/4/25.
//

import UIKit

class NewsViewController: UIViewController {
    
    //MARK: Properties
    
    let tableView = UITableView()
    let titleLabel = UILabel()
    var newsViewModel: NewsViewModel = NewsViewModel()
    
    //MARK: View Lifecycle Methods
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupDelegates()
        setupUI()
        
        newsViewModel.getDataFromServer {
            // you need to reload the data
            DispatchQueue.main.async {
                print("Data is fetched from server and reloaded")
                self.tableView.reloadData()
            }
        }

    }
}

//MARK: TableView DataSource Methods

extension NewsViewController: UITableViewDataSource{
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        newsViewModel.getNumberOfRows()
    }
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        guard let cell = tableView.dequeueReusableCell(withIdentifier: NewsTableCell.reuseIdentifier, for: indexPath) as? NewsTableCell else {
            return UITableViewCell()
        }
        cell.loadCellData(news: newsViewModel.getNews(Row: indexPath.row))
        return cell
    }
}

//MARK: TableView Delegate Methods

extension NewsViewController: UITableViewDelegate{
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        newsViewModel.getRowHeight()
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let selected = newsViewModel.getNews(Row: indexPath.row)
        let detailsVC = DetailsViewController(news: selected)
        navigationController?.pushViewController(detailsVC, animated: true)
    }
}

//MARK: Helper functions

extension NewsViewController {
    
    func setupUI() {
        view.backgroundColor = .black
        titleLabel.text = "News"
        titleLabel.textColor = .white
        titleLabel.font = UIFont(name: "TimesNewRomanPS-BoldMT", size: 35)
        titleLabel.textAlignment = .left
        titleLabel.translatesAutoresizingMaskIntoConstraints = false
        tableView.translatesAutoresizingMaskIntoConstraints = false
        tableView.backgroundColor = .black
        tableView.register(NewsTableCell.self, forCellReuseIdentifier: NewsTableCell.reuseIdentifier)
        let vStack = UIStackView(arrangedSubviews: [titleLabel, tableView])
        vStack.axis = .vertical
        vStack.spacing = 20
        vStack.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(vStack)
        
        self.navigationItem.leftBarButtonItem = UIBarButtonItem(title: "< Go Back", style: .plain, target: self, action: #selector(handleGoBack))
        
        NSLayoutConstraint.activate([
            vStack.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 24),
            vStack.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -24),
            vStack.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 32),
            tableView.heightAnchor.constraint(equalToConstant: 680),
            tableView.widthAnchor.constraint(equalToConstant: 393)
        ])
    }
    
    @objc func handleGoBack() {
        self.navigationController?.popViewController(animated: true)
    }
    
    func setupDelegates() {
        tableView.dataSource = self
        tableView.delegate = self
    }
}
