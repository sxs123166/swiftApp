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
    let email: String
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
        } catch {
            print("解析失败：\(error)")
        }
    }
    



}
