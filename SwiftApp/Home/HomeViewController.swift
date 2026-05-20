//
//  HomeViewController.swift
//  SwiftApp
//
//  Created by 被风吹落眼泪 on 2026/5/17.
//

import UIKit


// MARK: - HomeViewController

class HomeViewController: UIViewController {
    
    var data = ["JSON解析", "网络请求", "自动布局", "图片加载"]
    private let tableView = UITableView()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupTableView()
    }
    
    func setupTableView() {
        tableView.frame = CGRect(x: 15, y: 0, width: view.bounds.width - 30, height: view.bounds.height)
        tableView.delegate = self
        tableView.dataSource = self
        // 注册 Cell
        tableView.register(HomeTableViewCell.self, forCellReuseIdentifier: "HomeTableViewCell")
        // 布局
        view.addSubview(tableView)
    }
   
}

extension HomeViewController : UITableViewDelegate, UITableViewDataSource  {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return data.count;
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        // 取 cell
        guard let cell = tableView.dequeueReusableCell(
            withIdentifier: "HomeTableViewCell",
            for: indexPath
        ) as? HomeTableViewCell else {
            return UITableViewCell()
        }
        
        if(indexPath.row < data.count) {
            cell.setData(data[indexPath.row])
        } else {
            cell.setData("")
        }
        
        return cell
    }
    
    func numberOfRows(inSection section: Int) -> Int {
        return 1;
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        tableView.deselectRow(at: indexPath, animated: true)
        let index = indexPath.row;
        
        if(index == 0) {
            self.navigationController?.pushViewController(JSONTestViewController(), animated: true)
        }
        
    }
    
    
    func tableView(_ tableView: UITableView, titleForHeaderInSection section: Int) -> String? {
        return "水果列表"
    }
    
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 80
    }
    
    // 删除（左滑删除）
//    func tableView(_ tableView: UITableView, commit editingStyle: UITableViewCell.EditingStyle, forRowAt indexPath: IndexPath) {
//        if editingStyle == .delete {
//            tableView.deleteRows(at: [indexPath], with: .automatic)
//        }
//    }
    
}
