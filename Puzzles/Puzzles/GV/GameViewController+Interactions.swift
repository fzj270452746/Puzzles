//
//  GameViewController+Interactions.swift
//  Puzzles
//
//  Created by Zhao on 2025/11/8.
//

import UIKit

extension GameViewController {
    
    @objc func handleFragmentTap(_ recognizer: UITapGestureRecognizer) {
        guard let tappedFragment = recognizer.view as? PuzzleFragment else { return }
        
        if let firstFragment = firstSelectedFragment {
            if firstFragment === tappedFragment {
                deselectFragment(firstFragment)
                firstSelectedFragment = nil
            } else {
                exchangeFragmentPositions(fragment1: firstFragment, fragment2: tappedFragment)
                deselectFragment(firstFragment)
                firstSelectedFragment = nil
            }
        } else {
            selectFragment(tappedFragment)
            firstSelectedFragment = tappedFragment
        }
    }
    
    func selectFragment(_ fragment: PuzzleFragment) {
        UIView.animate(withDuration: 0.2, delay: 0, usingSpringWithDamping: 0.6, initialSpringVelocity: 0.5) {
            fragment.transform = CGAffineTransform(scaleX: 1.05, y: 1.05)
            fragment.alpha = 0.7
        }
    }
    
    func deselectFragment(_ fragment: PuzzleFragment) {
        UIView.animate(withDuration: 0.2) {
            fragment.transform = .identity
            fragment.alpha = 1.0
        }
    }
    
    func exchangeFragmentPositions(fragment1: PuzzleFragment, fragment2: PuzzleFragment) {
        let tempIndex = fragment1.currentIndex

        let index1 = puzzleFragments.firstIndex(where: { $0 === fragment1 }) ?? 0
        let index2 = puzzleFragments.firstIndex(where: { $0 === fragment2 }) ?? 0

        // 基于 currentIndex 计算标准的 frame，而不是直接交换 frame
        let gridSize = gameDifficulty.gridSize
        let fragmentDimension: CGFloat = 330.0 / CGFloat(gridSize)

        let row1 = fragment2.currentIndex / gridSize
        let col1 = fragment2.currentIndex % gridSize
        let newFrame1 = CGRect(
            x: CGFloat(col1) * fragmentDimension,
            y: CGFloat(row1) * fragmentDimension,
            width: fragmentDimension,
            height: fragmentDimension
        )

        let row2 = fragment1.currentIndex / gridSize
        let col2 = fragment1.currentIndex % gridSize
        let newFrame2 = CGRect(
            x: CGFloat(col2) * fragmentDimension,
            y: CGFloat(row2) * fragmentDimension,
            width: fragmentDimension,
            height: fragmentDimension
        )

        UIView.animate(withDuration: 0.3, delay: 0, usingSpringWithDamping: 0.7, initialSpringVelocity: 0.5, options: .curveEaseOut) {
            // 重置 transform 确保尺寸一致
            fragment1.transform = .identity
            fragment2.transform = .identity
            fragment1.alpha = 1.0
            fragment2.alpha = 1.0

            // 使用重新计算的 frame，确保尺寸完全一致
            fragment1.frame = newFrame1
            fragment2.frame = newFrame2
        } completion: { _ in
            fragment1.currentIndex = fragment2.currentIndex
            fragment2.currentIndex = tempIndex

            self.puzzleFragments.swapAt(index1, index2)

            self.accumulatedScore += self.gameDifficulty.swapPoints
            self.refreshScoreDisplay()
        }
    }
    
    @objc func activateHintDisplay() {
        let hintOverlay = UIImageView(image: completePuzzleVisual)
        hintOverlay.contentMode = .scaleAspectFit
        hintOverlay.frame = puzzleContainerView.frame
        hintOverlay.alpha = 0
        hintOverlay.layer.cornerRadius = 12
        hintOverlay.clipsToBounds = true
        hintOverlay.layer.borderWidth = 3
        hintOverlay.layer.borderColor = UIColor.systemYellow.cgColor
        view.addSubview(hintOverlay)
        
        UIView.animate(withDuration: 0.3) {
            hintOverlay.alpha = 0.9
        } completion: { _ in
            UIView.animate(withDuration: 0.3, delay: 2.0) {
                hintOverlay.alpha = 0
            } completion: { _ in
                hintOverlay.removeFromSuperview()
            }
        }
        
        accumulatedScore = max(0, accumulatedScore - 50)
        refreshScoreDisplay()
    }
}

