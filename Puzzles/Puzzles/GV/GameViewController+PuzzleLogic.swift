//
//  GameViewController+PuzzleLogic.swift
//  Puzzles
//
//  Created by Zhao on 2025/11/8.
//

import UIKit

extension GameViewController {
    
    func initializePuzzleConfiguration() {
        selectedMahjongTile = MahjongAssetRepository.sharedRepository.retrieveRandomTile()
        completePuzzleVisual = selectedMahjongTile.tileVisual
        
        let totalFragments = gameDifficulty.totalFragments
        properSequence = Array(0..<totalFragments)
        currentSequence = properSequence.shuffled()
        
        while currentSequence == properSequence {
            currentSequence = properSequence.shuffled()
        }
        
        generatePuzzleFragments()
        commenceChronometer()
    }
    
    func generatePuzzleFragments() {
        puzzleFragments.removeAll()
        puzzleContainerView.subviews.forEach { $0.removeFromSuperview() }

        guard let originalVisual = completePuzzleVisual else { return }

        let totalPuzzleSize: CGFloat = 330.0
        puzzleContainerView.frame.size = CGSize(width: totalPuzzleSize, height: totalPuzzleSize)

        let fragmentImages = sliceImageIntoFragments(image: originalVisual, rows: gridDimensionRows, columns: gridDimensionColumns)

        // 计算每个拼图块的固定尺寸
        let gridSize = gridDimensionColumns
        let fragmentDimension = totalPuzzleSize / CGFloat(gridSize)

        for displayIndex in 0..<gameDifficulty.totalFragments {
            let correctIndex = currentSequence[displayIndex]
            let fragmentImage = fragmentImages[correctIndex]

            let fragment = PuzzleFragment(image: fragmentImage, correctIndex: correctIndex, currentIndex: displayIndex)

            let rowPosition = displayIndex / gridDimensionColumns
            let columnPosition = displayIndex % gridDimensionColumns

            // 所有拼图块使用完全相同的尺寸，避免交换时尺寸不一致
            let fragmentFrame = CGRect(
                x: CGFloat(columnPosition) * fragmentDimension,
                y: CGFloat(rowPosition) * fragmentDimension,
                width: fragmentDimension,
                height: fragmentDimension
            )
            fragment.frame = fragmentFrame
            fragment.initialFrame = fragmentFrame

            let tapGesture = UITapGestureRecognizer(target: self, action: #selector(handleFragmentTap(_:)))
            fragment.addGestureRecognizer(tapGesture)
            fragment.isUserInteractionEnabled = true

            puzzleContainerView.addSubview(fragment)
            puzzleFragments.append(fragment)
        }
    }
    
    func sliceImageIntoFragments(image: UIImage, rows: Int, columns: Int) -> [UIImage] {
        var fragmentedImages: [UIImage] = []

        let targetSize: CGFloat = 330.0
        let resizedImage = resizeImageToExactSize(image: image, size: CGSize(width: targetSize, height: targetSize))

        guard let cgImage = resizedImage.cgImage else { return [] }

        let imageWidth = CGFloat(cgImage.width)
        let imageHeight = CGFloat(cgImage.height)
        let fragmentWidth = imageWidth / CGFloat(columns)
        let fragmentHeight = imageHeight / CGFloat(rows)

        for row in 0..<rows {
            for column in 0..<columns {
                let xOrigin = CGFloat(column) * fragmentWidth
                let yOrigin = CGFloat(row) * fragmentHeight

                let cropRect = CGRect(
                    x: xOrigin,
                    y: yOrigin,
                    width: fragmentWidth,
                    height: fragmentHeight
                )

                if let croppedCGImage = cgImage.cropping(to: cropRect) {
                    let fragmentImage = UIImage(cgImage: croppedCGImage, scale: resizedImage.scale, orientation: resizedImage.imageOrientation)
                    fragmentedImages.append(fragmentImage)
                }
            }
        }

        return fragmentedImages
    }
    
    func resizeImageToExactSize(image: UIImage, size: CGSize) -> UIImage {
        UIGraphicsBeginImageContextWithOptions(size, false, 0.0)
        image.draw(in: CGRect(origin: .zero, size: size))
        let resizedImage = UIGraphicsGetImageFromCurrentImageContext()
        UIGraphicsEndImageContext()
        return resizedImage ?? image
    }
    
    
    func validatePuzzleCompletion() {
        let currentArrangement = puzzleFragments.map { $0.correctIndex }
        
        if currentArrangement == properSequence {
            chronometer?.invalidate()
            accumulatedScore += calculateBonusScore()
            refreshScoreDisplay()
            displayVictoryCelebration()
        } else {
            displayIncorrectFeedback()
        }
    }
    
    func calculateBonusScore() -> Int {
        let baseReward = gameDifficulty.baseScore
        let timeBonus = max(0, gameDifficulty.maxTimeBonus - Int(elapsedDuration))
        return baseReward + timeBonus
    }
    
    @objc func refreshPuzzleGame() {
        let alertController = UIAlertController(
            title: "Refresh Puzzle",
            message: "Are you sure you want to restart? Your current progress will be lost.",
            preferredStyle: .alert
        )
        
        alertController.addAction(UIAlertAction(title: "Cancel", style: .cancel))
        alertController.addAction(UIAlertAction(title: "Refresh", style: .destructive) { [weak self] _ in
            self?.resetPuzzleGame()
        })
        
        present(alertController, animated: true)
    }
    
    func resetPuzzleGame() {
        chronometer?.invalidate()
        accumulatedScore = 0
        elapsedDuration = 0
        refreshScoreDisplay()
        refreshTimerDisplay()
        
        selectedMahjongTile = MahjongAssetRepository.sharedRepository.retrieveRandomTile()
        completePuzzleVisual = selectedMahjongTile.tileVisual
        
        let totalFragments = gameDifficulty.totalFragments
        properSequence = Array(0..<totalFragments)
        currentSequence = properSequence.shuffled()
        while currentSequence == properSequence {
            currentSequence = properSequence.shuffled()
        }
        
        generatePuzzleFragments()
        commenceChronometer()
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
            self.executeIntroductionAnimation()
        }
    }
    
    @objc func confirmPuzzleSolution() {
        validatePuzzleCompletion()
    }
    
    func displayIncorrectFeedback() {
        let feedbackView = UIView()
        feedbackView.backgroundColor = UIColor.systemRed.withAlphaComponent(0.9)
        feedbackView.layer.cornerRadius = 16
        feedbackView.frame = CGRect(x: 0, y: 0, width: 280, height: 150)
        feedbackView.center = view.center
        feedbackView.alpha = 0
        feedbackView.transform = CGAffineTransform(scaleX: 0.5, y: 0.5)
        view.addSubview(feedbackView)
        
        let iconLabel = UILabel()
        iconLabel.text = "❌"
        iconLabel.font = UIFont.systemFont(ofSize: 50)
        iconLabel.textAlignment = .center
        iconLabel.frame = CGRect(x: 0, y: 30, width: 280, height: 60)
        feedbackView.addSubview(iconLabel)
        
        let messageLabel = UILabel()
        messageLabel.text = "Not quite right!\nKeep trying!"
        messageLabel.font = UIFont.systemFont(ofSize: 20, weight: .bold)
        messageLabel.textColor = .white
        messageLabel.textAlignment = .center
        messageLabel.numberOfLines = 0
        messageLabel.frame = CGRect(x: 20, y: 90, width: 240, height: 50)
        feedbackView.addSubview(messageLabel)
        
        UIView.animate(withDuration: 0.3, delay: 0, usingSpringWithDamping: 0.7, initialSpringVelocity: 0.5) {
            feedbackView.alpha = 1
            feedbackView.transform = .identity
        } completion: { _ in
            UIView.animate(withDuration: 0.3, delay: 1.5) {
                feedbackView.alpha = 0
                feedbackView.transform = CGAffineTransform(scaleX: 0.5, y: 0.5)
            } completion: { _ in
                feedbackView.removeFromSuperview()
            }
        }
        
        view.isUserInteractionEnabled = false
        DispatchQueue.main.asyncAfter(deadline: .now() + 2.0) {
            self.view.isUserInteractionEnabled = true
        }
    }
}

