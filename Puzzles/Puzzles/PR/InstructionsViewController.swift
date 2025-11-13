//
//  InstructionsViewController.swift
//  Puzzles
//
//  Created by Zhao on 2025/11/8.
//

import UIKit

class InstructionsViewController: UIViewController {
    
    let backgroundVisualLayer = UIImageView()
    let overlayDimLayer = UIView()
    let retreatButton = NavigationBackButton()
    let titleDisplayLabel = UILabel()
    let scrollContainerView = UIScrollView()
    let contentStackView = UIStackView()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        configureInterfaceElements()
        establishConstraintLayout()
        populateInstructionsContent()
    }
    
    func configureInterfaceElements() {
        backgroundVisualLayer.image = UIImage(named: "puzImage")
        backgroundVisualLayer.contentMode = .scaleAspectFill
        view.addSubview(backgroundVisualLayer)
        
        overlayDimLayer.backgroundColor = UIColor(white: 0, alpha: 0.3)
        view.addSubview(overlayDimLayer)
        
        retreatButton.addTarget(self, action: #selector(dismissInterface), for: .touchUpInside)
        view.addSubview(retreatButton)
        
        titleDisplayLabel.text = "How to Play"
        titleDisplayLabel.font = UIFont.systemFont(ofSize: 36, weight: .black)
        titleDisplayLabel.textColor = .white
        titleDisplayLabel.textAlignment = .center
        titleDisplayLabel.shadowColor = .black
        titleDisplayLabel.shadowOffset = CGSize(width: 0, height: 2)
        view.addSubview(titleDisplayLabel)
        
        scrollContainerView.backgroundColor = .clear
        scrollContainerView.showsVerticalScrollIndicator = true
        scrollContainerView.alwaysBounceVertical = true
        view.addSubview(scrollContainerView)
        
        contentStackView.axis = .vertical
        contentStackView.spacing = 20
        contentStackView.alignment = .fill
        contentStackView.distribution = .fill
        scrollContainerView.addSubview(contentStackView)
    }
    
    func establishConstraintLayout() {
        backgroundVisualLayer.translatesAutoresizingMaskIntoConstraints = false
        overlayDimLayer.translatesAutoresizingMaskIntoConstraints = false
        retreatButton.translatesAutoresizingMaskIntoConstraints = false
        titleDisplayLabel.translatesAutoresizingMaskIntoConstraints = false
        scrollContainerView.translatesAutoresizingMaskIntoConstraints = false
        contentStackView.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            backgroundVisualLayer.topAnchor.constraint(equalTo: view.topAnchor),
            backgroundVisualLayer.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            backgroundVisualLayer.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            backgroundVisualLayer.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            
            overlayDimLayer.topAnchor.constraint(equalTo: view.topAnchor),
            overlayDimLayer.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            overlayDimLayer.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            overlayDimLayer.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            
            retreatButton.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 16),
            retreatButton.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 16),
            retreatButton.widthAnchor.constraint(equalToConstant: 44),
            retreatButton.heightAnchor.constraint(equalToConstant: 44),
            
            titleDisplayLabel.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 16),
            titleDisplayLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            
            scrollContainerView.topAnchor.constraint(equalTo: titleDisplayLabel.bottomAnchor, constant: 30),
            scrollContainerView.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            scrollContainerView.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            scrollContainerView.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor, constant: -20),
            
            contentStackView.topAnchor.constraint(equalTo: scrollContainerView.topAnchor),
            contentStackView.leadingAnchor.constraint(equalTo: scrollContainerView.leadingAnchor),
            contentStackView.trailingAnchor.constraint(equalTo: scrollContainerView.trailingAnchor),
            contentStackView.bottomAnchor.constraint(equalTo: scrollContainerView.bottomAnchor),
            contentStackView.widthAnchor.constraint(equalTo: scrollContainerView.widthAnchor)
        ])
    }
    
    func populateInstructionsContent() {
        let instructions = [
            InstructionSection(
                icon: "🎮",
                title: "Game Objective",
                description: "Arrange the scattered Mahjong tile pieces to recreate the original tile. Select your difficulty, tap pieces to swap them, then confirm your solution."
            ),
            InstructionSection(
                icon: "🎯",
                title: "Difficulty Levels",
                description: "Choose from three difficulty levels:\n• Easy (3×3): 9 pieces, 10 pts/swap\n• Normal (4×4): 16 pieces, 15 pts/swap\n• Hard (5×5): 25 pieces, 20 pts/swap"
            ),
            InstructionSection(
                icon: "👆",
                title: "How to Swap Pieces",
                description: "Tap any puzzle piece to select it (it will become slightly transparent). Then tap another piece to swap their positions. Tap the same piece again to deselect it."
            ),
            InstructionSection(
                icon: "👀",
                title: "Initial Preview",
                description: "At the start of each game, you'll see a brief preview animation showing the complete Mahjong tile. Pay attention and try to remember the pattern!"
            ),
            InstructionSection(
                icon: "✅",
                title: "Confirm Button",
                description: "When you think you've solved the puzzle, tap the 'Confirm' button to check your solution. If correct, you'll see a victory celebration! If not, keep trying."
            ),
            InstructionSection(
                icon: "🔄",
                title: "Refresh Button",
                description: "Tap the 'Refresh' button to restart with a completely new Mahjong tile. This will reset your score, timer, and randomly select a new tile image."
            ),
            InstructionSection(
                icon: "💡",
                title: "Hint System",
                description: "Tap the 'Hint' button to see the complete tile for 2 seconds. This will help you solve the puzzle, but costs you 50 points."
            ),
            InstructionSection(
                icon: "⚡",
                title: "Scoring System",
                description: "Earn points by swapping pieces and completing puzzles. Higher difficulty = more points! Base rewards: Easy (1000), Normal (2000), Hard (3000). Plus time bonus!"
            ),
            InstructionSection(
                icon: "🏆",
                title: "Game Records",
                description: "All completed games are automatically saved with your score, time, and difficulty. View your history in Game Records, where you can delete individual entries or clear all."
            ),
            InstructionSection(
                icon: "💎",
                title: "Pro Tips",
                description: "• Start with corners and edges\n• Use the initial preview wisely\n• Higher difficulty = bigger rewards\n• Complete faster for time bonus\n• Save hints for tough spots"
            )
        ]
        
        for instruction in instructions {
            let instructionCard = createInstructionCard(section: instruction)
            contentStackView.addArrangedSubview(instructionCard)
        }
    }
    
    func createInstructionCard(section: InstructionSection) -> UIView {
        let cardContainer = UIView()
        cardContainer.backgroundColor = UIColor(white: 1, alpha: 0.9)
        cardContainer.layer.cornerRadius = 16
        cardContainer.layer.shadowColor = UIColor.black.cgColor
        cardContainer.layer.shadowOffset = CGSize(width: 0, height: 2)
        cardContainer.layer.shadowRadius = 6
        cardContainer.layer.shadowOpacity = 0.3
        cardContainer.translatesAutoresizingMaskIntoConstraints = false
        
        let iconLabel = UILabel()
        iconLabel.text = section.icon
        iconLabel.font = UIFont.systemFont(ofSize: 40)
        iconLabel.textAlignment = .center
        iconLabel.translatesAutoresizingMaskIntoConstraints = false
        cardContainer.addSubview(iconLabel)
        
        let titleLabel = UILabel()
        titleLabel.text = section.title
        titleLabel.font = UIFont.systemFont(ofSize: 22, weight: .bold)
        titleLabel.textColor = .darkGray
        titleLabel.numberOfLines = 0
        titleLabel.translatesAutoresizingMaskIntoConstraints = false
        cardContainer.addSubview(titleLabel)
        
        let descriptionLabel = UILabel()
        descriptionLabel.text = section.description
        descriptionLabel.font = UIFont.systemFont(ofSize: 16, weight: .regular)
        descriptionLabel.textColor = .gray
        descriptionLabel.numberOfLines = 0
        descriptionLabel.translatesAutoresizingMaskIntoConstraints = false
        cardContainer.addSubview(descriptionLabel)
        
        NSLayoutConstraint.activate([
            cardContainer.heightAnchor.constraint(greaterThanOrEqualToConstant: 120),
            
            iconLabel.topAnchor.constraint(equalTo: cardContainer.topAnchor, constant: 20),
            iconLabel.leadingAnchor.constraint(equalTo: cardContainer.leadingAnchor, constant: 20),
            iconLabel.widthAnchor.constraint(equalToConstant: 50),
            
            titleLabel.topAnchor.constraint(equalTo: cardContainer.topAnchor, constant: 20),
            titleLabel.leadingAnchor.constraint(equalTo: iconLabel.trailingAnchor, constant: 15),
            titleLabel.trailingAnchor.constraint(equalTo: cardContainer.trailingAnchor, constant: -20),
            
            descriptionLabel.topAnchor.constraint(equalTo: titleLabel.bottomAnchor, constant: 10),
            descriptionLabel.leadingAnchor.constraint(equalTo: iconLabel.trailingAnchor, constant: 15),
            descriptionLabel.trailingAnchor.constraint(equalTo: cardContainer.trailingAnchor, constant: -20),
            descriptionLabel.bottomAnchor.constraint(equalTo: cardContainer.bottomAnchor, constant: -20)
        ])
        
        return cardContainer
    }
    
    @objc func dismissInterface() {
        dismiss(animated: true)
    }
}

struct InstructionSection {
    let icon: String
    let title: String
    let description: String
}

