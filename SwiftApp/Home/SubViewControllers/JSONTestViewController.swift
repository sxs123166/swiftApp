//
//  JSONTestViewController.swift
//  SwiftApp
//
//  Created by 被风吹落眼泪 on 2026/5/20.
//

import UIKit

// 1. 定义数据模型，遵循 Codable
struct User: Codable {
    let id: Int
    let name: String
    let email: String?
    let isActive: Bool

    // 如果 JSON key 与属性名不一致，用 CodingKeys 映射
    enum CodingKeys: String, CodingKey {
        case id
        case name
        case email
        case isActive = "is_active"  // JSON: "is_active" → Swift: isActive
    }
}

class JSONTestViewController: UIViewController {

    override func viewDidLoad() {
        super.viewDidLoad()

        // 2. JSON 字符串
        let jsonString = """
        {
            "id": 1,
            "name": "张三",
            "email": "zhangsan@example.com",
            "is_active": true
        }
        """
        
        // 3. 解析
        let jsonData = jsonString.data(using: .utf8)!

        do {
            let user = try JSONDecoder().decode(User.self, from: jsonData)
            print(user.name)     // 张三
            print(user.isActive) // true
            if let email = user.email {
                print(email)
            } else {
                print("default")
            }
            print(user.email ?? "default")
        } catch {
            print("解析失败：\(error)")
        }
        
        
        
        
        
        let jsonArray = """
        [
            {"id": 1, "name": "张三", "email": "a@example.com", "is_active": true},
            {"id": 2, "name": "李四", "email": "b@example.com", "is_active": false}
        ]
        """

        let data = jsonArray.data(using: .utf8)!
    
        do {
            let users = try JSONDecoder().decode([User].self, from: data)
            users.forEach { print($0.name) }
        } catch {
            print("解析失败：\(error)")
        }
    }
    
    
}
