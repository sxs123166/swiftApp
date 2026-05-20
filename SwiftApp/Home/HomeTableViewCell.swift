//
//  HomeTableViewCell.swift
//  SwiftApp
//
//  Created by 被风吹落眼泪 on 2026/5/20.
//

import UIKit

class HomeTableViewCell: UITableViewCell {
    
    let titleLabel = UILabel();
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    public override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        // 背景色
        self.backgroundColor = .green
        self.layer.cornerRadius = 20
        addSubview(titleLabel)
    }
    
    public func setData(_ data : String) {
        self.titleLabel.text = data;
        self.titleLabel.sizeToFit();
        
        self.titleLabel.frame = CGRect(x: (UIScreen.main.bounds.width  -  self.titleLabel.frame.size.width) / 2, y: (self.bounds.height  -  self.titleLabel.frame.size.height) / 2, width: self.titleLabel.frame.size.width, height: self.titleLabel.frame.size.height)
        
    }
   
    
    
}
