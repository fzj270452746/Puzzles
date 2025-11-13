//
//  GameViewController.swift
//  Puzzles
//
//  Created by Zhao on 2025/11/8.
//

import UIKit

class GameViewController: UIViewController {
    
    let backgroundVisualLayer = UIImageView()
    let overlayDimLayer = UIView()
    let retreatButton = NavigationBackButton()
    let scoreDisplayLabel = UILabel()
    let timerDisplayLabel = UILabel()
    let difficultyDisplayLabel = UILabel()
    let hintRevealButton = StylizedButton(labelText: "Hint", appearance: .accent)
    let refreshPuzzleButton = StylizedButton(labelText: "Refresh", appearance: .secondary)
    let confirmSolutionButton = StylizedButton(labelText: "Confirm", appearance: .primary)
    let puzzleContainerView = UIView()
    
    var selectedMahjongTile: MahjongTileAsset!
    var completePuzzleVisual: UIImage!
    var puzzleFragments: [PuzzleFragment] = []
    var properSequence: [Int] = []
    var currentSequence: [Int] = []
    
    var accumulatedScore: Int = 0
    var elapsedDuration: TimeInterval = 0
    var chronometer: Timer?
    var firstSelectedFragment: PuzzleFragment?
    
    let gameDifficulty: GameDifficulty
    var gridDimensionColumns: Int { return gameDifficulty.gridSize }
    var gridDimensionRows: Int { return gameDifficulty.gridSize }
    
    init(difficulty: GameDifficulty = .easy) {
        self.gameDifficulty = difficulty
        super.init(nibName: nil, bundle: nil)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        configureInterfaceElements()
        establishConstraintLayout()
        initializePuzzleConfiguration()
    }
    
    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        executeIntroductionAnimation()
    }
    
    func configureInterfaceElements() {
        backgroundVisualLayer.image = UIImage(named: "puzImage")
        backgroundVisualLayer.contentMode = .scaleAspectFill
        view.addSubview(backgroundVisualLayer)
        
        overlayDimLayer.backgroundColor = UIColor(white: 0, alpha: 0.3)
        view.addSubview(overlayDimLayer)
        
        retreatButton.addTarget(self, action: #selector(dismissGameInterface), for: .touchUpInside)
        view.addSubview(retreatButton)
        
        scoreDisplayLabel.font = UIFont.systemFont(ofSize: 20, weight: .bold)
        scoreDisplayLabel.textColor = .white
        scoreDisplayLabel.backgroundColor = UIColor(white: 0, alpha: 0.5)
        scoreDisplayLabel.layer.cornerRadius = 8
        scoreDisplayLabel.clipsToBounds = true
        scoreDisplayLabel.textAlignment = .center
        scoreDisplayLabel.text = "Score: 0"
        scoreDisplayLabel.adjustsFontSizeToFitWidth = true
        scoreDisplayLabel.minimumScaleFactor = 0.7
        view.addSubview(scoreDisplayLabel)
        
        timerDisplayLabel.font = UIFont.systemFont(ofSize: 20, weight: .bold)
        timerDisplayLabel.textColor = .white
        timerDisplayLabel.backgroundColor = UIColor(white: 0, alpha: 0.5)
        timerDisplayLabel.layer.cornerRadius = 8
        timerDisplayLabel.clipsToBounds = true
        timerDisplayLabel.textAlignment = .center
        timerDisplayLabel.text = "Time: 00:00"
        timerDisplayLabel.adjustsFontSizeToFitWidth = true
        timerDisplayLabel.minimumScaleFactor = 0.7
        view.addSubview(timerDisplayLabel)
        
        difficultyDisplayLabel.text = gameDifficulty.displayName
        difficultyDisplayLabel.font = UIFont.systemFont(ofSize: 18, weight: .bold)
        difficultyDisplayLabel.textColor = .white
        difficultyDisplayLabel.backgroundColor = gameDifficulty.colorTheme
        difficultyDisplayLabel.layer.cornerRadius = 8
        difficultyDisplayLabel.clipsToBounds = true
        difficultyDisplayLabel.textAlignment = .center
        view.addSubview(difficultyDisplayLabel)
        
        hintRevealButton.addTarget(self, action: #selector(activateHintDisplay), for: .touchUpInside)
        view.addSubview(hintRevealButton)
        
        refreshPuzzleButton.addTarget(self, action: #selector(refreshPuzzleGame), for: .touchUpInside)
        view.addSubview(refreshPuzzleButton)
        
        confirmSolutionButton.addTarget(self, action: #selector(confirmPuzzleSolution), for: .touchUpInside)
        view.addSubview(confirmSolutionButton)
        
        puzzleContainerView.backgroundColor = .clear
        view.addSubview(puzzleContainerView)
    }
    
    func establishConstraintLayout() {
        backgroundVisualLayer.translatesAutoresizingMaskIntoConstraints = false
        overlayDimLayer.translatesAutoresizingMaskIntoConstraints = false
        retreatButton.translatesAutoresizingMaskIntoConstraints = false
        scoreDisplayLabel.translatesAutoresizingMaskIntoConstraints = false
        timerDisplayLabel.translatesAutoresizingMaskIntoConstraints = false
        difficultyDisplayLabel.translatesAutoresizingMaskIntoConstraints = false
        hintRevealButton.translatesAutoresizingMaskIntoConstraints = false
        refreshPuzzleButton.translatesAutoresizingMaskIntoConstraints = false
        confirmSolutionButton.translatesAutoresizingMaskIntoConstraints = false
        puzzleContainerView.translatesAutoresizingMaskIntoConstraints = false
        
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
            
            scoreDisplayLabel.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 16),
            scoreDisplayLabel.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -16),
            scoreDisplayLabel.widthAnchor.constraint(equalToConstant: 140),
            scoreDisplayLabel.heightAnchor.constraint(equalToConstant: 44),
            
            timerDisplayLabel.topAnchor.constraint(equalTo: scoreDisplayLabel.bottomAnchor, constant: 12),
            timerDisplayLabel.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -16),
            timerDisplayLabel.widthAnchor.constraint(equalToConstant: 140),
            timerDisplayLabel.heightAnchor.constraint(equalToConstant: 44),
            
            difficultyDisplayLabel.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 16),
            difficultyDisplayLabel.leadingAnchor.constraint(equalTo: retreatButton.trailingAnchor, constant: 12),
            difficultyDisplayLabel.widthAnchor.constraint(equalToConstant: 120),
            difficultyDisplayLabel.heightAnchor.constraint(equalToConstant: 44),
            
            confirmSolutionButton.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor, constant: -20),
            confirmSolutionButton.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            confirmSolutionButton.widthAnchor.constraint(equalToConstant: 150),
            confirmSolutionButton.heightAnchor.constraint(equalToConstant: 50),
            
            hintRevealButton.bottomAnchor.constraint(equalTo: confirmSolutionButton.topAnchor, constant: -15),
            hintRevealButton.trailingAnchor.constraint(equalTo: view.centerXAnchor, constant: -10),
            hintRevealButton.widthAnchor.constraint(equalToConstant: 120),
            hintRevealButton.heightAnchor.constraint(equalToConstant: 50),
            
            refreshPuzzleButton.bottomAnchor.constraint(equalTo: confirmSolutionButton.topAnchor, constant: -15),
            refreshPuzzleButton.leadingAnchor.constraint(equalTo: view.centerXAnchor, constant: 10),
            refreshPuzzleButton.widthAnchor.constraint(equalToConstant: 120),
            refreshPuzzleButton.heightAnchor.constraint(equalToConstant: 50),
            
            puzzleContainerView.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            puzzleContainerView.centerYAnchor.constraint(equalTo: view.centerYAnchor),
            puzzleContainerView.widthAnchor.constraint(equalToConstant: 330),
            puzzleContainerView.heightAnchor.constraint(equalToConstant: 330)
        ])
    }
    
    @objc func dismissGameInterface() {
        chronometer?.invalidate()
        dismiss(animated: true)
    }
}

