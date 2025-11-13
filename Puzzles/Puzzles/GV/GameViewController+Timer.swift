//
//  GameViewController+Timer.swift
//  Puzzles
//
//  Created by Zhao on 2025/11/8.
//

import UIKit

extension GameViewController {
    
    func commenceChronometer() {
        elapsedDuration = 0
        chronometer = Timer.scheduledTimer(withTimeInterval: 1.0, repeats: true) { [weak self] _ in
            self?.elapsedDuration += 1
            self?.refreshTimerDisplay()
        }
    }
    
    func refreshTimerDisplay() {
        let minutes = Int(elapsedDuration) / 60
        let seconds = Int(elapsedDuration) % 60
        timerDisplayLabel.text = String(format: "Time: %02d:%02d", minutes, seconds)
    }
    
    func refreshScoreDisplay() {
        scoreDisplayLabel.text = "Score: \(accumulatedScore)"
        
        UIView.animate(withDuration: 0.2) {
            self.scoreDisplayLabel.transform = CGAffineTransform(scaleX: 1.2, y: 1.2)
        } completion: { _ in
            UIView.animate(withDuration: 0.2) {
                self.scoreDisplayLabel.transform = .identity
            }
        }
    }
}

