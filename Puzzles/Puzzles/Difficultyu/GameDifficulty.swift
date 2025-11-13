//
//  GameDifficulty.swift
//  Puzzles
//
//  Created by Zhao on 2025/11/8.
//

import UIKit

enum GameDifficulty: String, CaseIterable {
    case easy = "Easy"
    case normal = "Normal"
    case hard = "Hard"
    
    var gridSize: Int {
        switch self {
        case .easy:
            return 3
        case .normal:
            return 4
        case .hard:
            return 5
        }
    }
    
    var totalFragments: Int {
        return gridSize * gridSize
    }
    
    var fragmentSize: CGFloat {
        return 330.0 / CGFloat(gridSize)
    }
    
    var baseScore: Int {
        switch self {
        case .easy:
            return 1000
        case .normal:
            return 2000
        case .hard:
            return 3000
        }
    }
    
    var maxTimeBonus: Int {
        switch self {
        case .easy:
            return 300
        case .normal:
            return 500
        case .hard:
            return 800
        }
    }
    
    var swapPoints: Int {
        switch self {
        case .easy:
            return 10
        case .normal:
            return 15
        case .hard:
            return 20
        }
    }
    
    var displayName: String {
        switch self {
        case .easy:
            return "Easy (3×3)"
        case .normal:
            return "Normal (4×4)"
        case .hard:
            return "Hard (5×5)"
        }
    }
    
    var colorTheme: UIColor {
        switch self {
        case .easy:
            return UIColor(red: 0.4, green: 0.7, blue: 0.4, alpha: 0.9)
        case .normal:
            return UIColor(red: 0.9, green: 0.7, blue: 0.2, alpha: 0.9)
        case .hard:
            return UIColor(red: 0.8, green: 0.3, blue: 0.3, alpha: 0.9)
        }
    }
}

