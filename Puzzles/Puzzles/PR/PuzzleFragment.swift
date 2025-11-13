//
//  PuzzleFragment.swift
//  Puzzles
//
//  Created by Zhao on 2025/11/8.
//

import UIKit

class PuzzleFragment: UIImageView {

    let correctIndex: Int
    var currentIndex: Int
    var initialFrame: CGRect = .zero

    init(image: UIImage, correctIndex: Int, currentIndex: Int) {
        self.correctIndex = correctIndex
        self.currentIndex = currentIndex
        super.init(image: image)
        configureVisualAppearance()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    func configureVisualAppearance() {
        contentMode = .scaleToFill
        clipsToBounds = true
        layer.masksToBounds = true
        layer.borderWidth = 0
        layer.borderColor = UIColor.clear.cgColor
        layer.cornerRadius = 0

        // 禁用自动调整大小，确保 frame 变化时图片不会被意外缩放
        autoresizesSubviews = false
        translatesAutoresizingMaskIntoConstraints = true
    }
}

