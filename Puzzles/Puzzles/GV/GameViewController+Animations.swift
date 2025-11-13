//
//  GameViewController+Animations.swift
//  Puzzles
//
//  Created by Zhao on 2025/11/8.
//

import UIKit

extension GameViewController {
    
    func executeIntroductionAnimation() {
        for (index, fragment) in puzzleFragments.enumerated() {
            fragment.alpha = 0
            fragment.transform = CGAffineTransform(scaleX: 0.3, y: 0.3).rotated(by: .pi)
            
            UIView.animate(withDuration: 0.6, delay: Double(index) * 0.1, usingSpringWithDamping: 0.6, initialSpringVelocity: 0.8, options: .curveEaseOut) {
                fragment.alpha = 1
                fragment.transform = .identity
            }
        }
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) {
            self.demonstratePuzzleSolution()
        }
    }
    
    func demonstratePuzzleSolution() {
        let demonstrationOverlay = UIImageView(image: completePuzzleVisual)
        demonstrationOverlay.contentMode = .scaleAspectFit
        demonstrationOverlay.frame = puzzleContainerView.frame
        demonstrationOverlay.alpha = 0
        demonstrationOverlay.layer.cornerRadius = 12
        demonstrationOverlay.clipsToBounds = true
        demonstrationOverlay.layer.borderWidth = 4
        demonstrationOverlay.layer.borderColor = UIColor.systemGreen.cgColor
        demonstrationOverlay.transform = CGAffineTransform(scaleX: 1.5, y: 1.5)
        view.addSubview(demonstrationOverlay)
        
        let instructionLabel = UILabel()
        instructionLabel.text = "Remember this pattern!"
        instructionLabel.font = UIFont.systemFont(ofSize: 24, weight: .bold)
        instructionLabel.textColor = .white
        instructionLabel.textAlignment = .center
        instructionLabel.backgroundColor = UIColor.systemGreen.withAlphaComponent(0.8)
        instructionLabel.layer.cornerRadius = 12
        instructionLabel.clipsToBounds = true
        instructionLabel.alpha = 0
        instructionLabel.frame = CGRect(x: 0, y: 0, width: 300, height: 50)
        instructionLabel.center = CGPoint(x: view.center.x, y: puzzleContainerView.frame.minY - 60)
        view.addSubview(instructionLabel)
        
        UIView.animate(withDuration: 0.4) {
            demonstrationOverlay.alpha = 1
            demonstrationOverlay.transform = .identity
            instructionLabel.alpha = 1
        } completion: { _ in
            UIView.animate(withDuration: 0.4, delay: 2.5) {
                demonstrationOverlay.alpha = 0
                demonstrationOverlay.transform = CGAffineTransform(scaleX: 0.5, y: 0.5)
                instructionLabel.alpha = 0
            } completion: { _ in
                demonstrationOverlay.removeFromSuperview()
                instructionLabel.removeFromSuperview()
            }
        }
    }
    
    func displayVictoryCelebration() {
        let celebrationOverlay = UIView(frame: view.bounds)
        celebrationOverlay.backgroundColor = UIColor(white: 0, alpha: 0.7)
        celebrationOverlay.alpha = 0
        view.addSubview(celebrationOverlay)
        
        let celebrationContainer = UIView()
        celebrationContainer.backgroundColor = UIColor(white: 1, alpha: 0.95)
        celebrationContainer.layer.cornerRadius = 20
        celebrationContainer.transform = CGAffineTransform(scaleX: 0.5, y: 0.5)
        celebrationContainer.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(celebrationContainer)
        
        let victoryLabel = UILabel()
        victoryLabel.text = "🎉 Puzzle Completed! 🎉"
        victoryLabel.font = UIFont.systemFont(ofSize: 28, weight: .black)
        victoryLabel.textColor = .systemGreen
        victoryLabel.textAlignment = .center
        victoryLabel.numberOfLines = 0
        victoryLabel.translatesAutoresizingMaskIntoConstraints = false
        celebrationContainer.addSubview(victoryLabel)
        
        let scoreLabel = UILabel()
        scoreLabel.text = "Final Score: \(accumulatedScore)"
        scoreLabel.font = UIFont.systemFont(ofSize: 22, weight: .bold)
        scoreLabel.textColor = .darkGray
        scoreLabel.textAlignment = .center
        scoreLabel.translatesAutoresizingMaskIntoConstraints = false
        celebrationContainer.addSubview(scoreLabel)
        
        let timeLabel = UILabel()
        let minutes = Int(elapsedDuration) / 60
        let seconds = Int(elapsedDuration) % 60
        timeLabel.text = String(format: "Time: %02d:%02d", minutes, seconds)
        timeLabel.font = UIFont.systemFont(ofSize: 20, weight: .semibold)
        timeLabel.textColor = .darkGray
        timeLabel.textAlignment = .center
        timeLabel.translatesAutoresizingMaskIntoConstraints = false
        celebrationContainer.addSubview(timeLabel)
        
        let continueButton = StylizedButton(labelText: "Continue", appearance: .primary)
        continueButton.addTarget(self, action: #selector(dismissGameInterface), for: .touchUpInside)
        continueButton.translatesAutoresizingMaskIntoConstraints = false
        celebrationContainer.addSubview(continueButton)
        
        NSLayoutConstraint.activate([
            celebrationContainer.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            celebrationContainer.centerYAnchor.constraint(equalTo: view.centerYAnchor),
            celebrationContainer.widthAnchor.constraint(equalToConstant: 320),
            celebrationContainer.heightAnchor.constraint(equalToConstant: 280),
            
            victoryLabel.topAnchor.constraint(equalTo: celebrationContainer.topAnchor, constant: 30),
            victoryLabel.leadingAnchor.constraint(equalTo: celebrationContainer.leadingAnchor, constant: 20),
            victoryLabel.trailingAnchor.constraint(equalTo: celebrationContainer.trailingAnchor, constant: -20),
            
            scoreLabel.topAnchor.constraint(equalTo: victoryLabel.bottomAnchor, constant: 30),
            scoreLabel.centerXAnchor.constraint(equalTo: celebrationContainer.centerXAnchor),
            
            timeLabel.topAnchor.constraint(equalTo: scoreLabel.bottomAnchor, constant: 15),
            timeLabel.centerXAnchor.constraint(equalTo: celebrationContainer.centerXAnchor),
            
            continueButton.bottomAnchor.constraint(equalTo: celebrationContainer.bottomAnchor, constant: -25),
            continueButton.centerXAnchor.constraint(equalTo: celebrationContainer.centerXAnchor),
            continueButton.widthAnchor.constraint(equalToConstant: 200),
            continueButton.heightAnchor.constraint(equalToConstant: 50)
        ])
        
        UIView.animate(withDuration: 0.3) {
            celebrationOverlay.alpha = 1
        }
        
        UIView.animate(withDuration: 0.5, delay: 0.1, usingSpringWithDamping: 0.7, initialSpringVelocity: 0.5, options: .curveEaseOut) {
            celebrationContainer.transform = .identity
        }
        
        let record = GameRecordEntry(
            achievementScore: accumulatedScore,
            completionTimestamp: Date(),
            puzzleDifficulty: gameDifficulty.rawValue,
            durationElapsed: elapsedDuration
        )
        ScoreArchiver.sharedArchiver.preserveRecord(record)
        
        generateVictoryCelebrationParticles()
    }
    
    func generateVictoryCelebrationParticles() {
        for _ in 0..<30 {
            let particle = UIView(frame: CGRect(x: 0, y: 0, width: 10, height: 10))
            particle.backgroundColor = [UIColor.systemRed, .systemBlue, .systemGreen, .systemYellow, .systemPurple].randomElement()
            particle.layer.cornerRadius = 5
            particle.center = CGPoint(x: view.center.x, y: view.center.y)
            view.addSubview(particle)
            
            let randomX = CGFloat.random(in: -200...200)
            let randomY = CGFloat.random(in: -300...(-100))
            
            UIView.animate(withDuration: 1.5, delay: 0, options: .curveEaseOut) {
                particle.center = CGPoint(
                    x: particle.center.x + randomX,
                    y: particle.center.y + randomY
                )
                particle.alpha = 0
                particle.transform = CGAffineTransform(scaleX: 2, y: 2)
            } completion: { _ in
                particle.removeFromSuperview()
            }
        }
    }
}

