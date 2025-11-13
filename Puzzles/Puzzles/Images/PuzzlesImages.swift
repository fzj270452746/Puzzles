//
//  PuzzlesImages.swift
//  Puzzles
//
//  Created by Zhao on 2025/11/8.
//

import UIKit

struct MahjongTileAsset {
    let tileVisual: UIImage
    let tileIdentifier: String
    let categoryTag: TileCategory
    
    enum TileCategory: String, CaseIterable {
        case bamboo = "Bamboo"
        case character = "Character"
        case dot = "Dot"
    }
}

class MahjongAssetRepository {
    static let sharedRepository = MahjongAssetRepository()
    
    let bambooCollection: [MahjongTileAsset]
    let characterCollection: [MahjongTileAsset]
    let dotCollection: [MahjongTileAsset]
    let completeCollection: [MahjongTileAsset]
    
    init() {
        bambooCollection = (1...9).map { identifier in
            MahjongTileAsset(
                tileVisual: UIImage(named: "zitiao \(identifier)")!,
                tileIdentifier: "\(identifier)",
                categoryTag: .bamboo
            )
        }
        
        characterCollection = (1...9).map { identifier in
            MahjongTileAsset(
                tileVisual: UIImage(named: "zitong \(identifier)")!,
                tileIdentifier: "\(identifier)",
                categoryTag: .character
            )
        }
        
        dotCollection = (1...9).map { identifier in
            MahjongTileAsset(
                tileVisual: UIImage(named: "ziwan \(identifier)")!,
                tileIdentifier: "\(identifier)",
                categoryTag: .dot
            )
        }
        
        completeCollection = bambooCollection + characterCollection + dotCollection
    }
    
    func retrieveRandomTile() -> MahjongTileAsset {
        return completeCollection.randomElement()!
    }
    
    func retrieveTilesByCategory(_ category: MahjongTileAsset.TileCategory) -> [MahjongTileAsset] {
        switch category {
        case .bamboo:
            return bambooCollection
        case .character:
            return characterCollection
        case .dot:
            return dotCollection
        }
    }
}

