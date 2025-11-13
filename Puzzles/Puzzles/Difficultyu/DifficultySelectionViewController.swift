//
//  DifficultySelectionViewController.swift
//  Puzzles
//
//  Created by Zhao on 2025/11/8.
//

import UIKit

class DifficultySelectionViewController: UIViewController {
    
    let backgroundVisualLayer = UIImageView()
    let overlayDimLayer = UIView()
    let retreatButton = NavigationBackButton()
    let titleDisplayLabel = UILabel()
    let subtitleDisplayLabel = UILabel()
    
    let easyDifficultyButton = DifficultyButton(difficulty: .easy)
    let normalDifficultyButton = DifficultyButton(difficulty: .normal)
    let hardDifficultyButton = DifficultyButton(difficulty: .hard)
    
    override func viewDidLoad() {
        super.viewDidLoad()
        configureInterfaceElements()
        establishConstraintLayout()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        initiateEntranceAnimation()
    }
    
    func configureInterfaceElements() {
        backgroundVisualLayer.image = UIImage(named: "puzImage")
        backgroundVisualLayer.contentMode = .scaleAspectFill
        view.addSubview(backgroundVisualLayer)
        
        overlayDimLayer.backgroundColor = UIColor(white: 0, alpha: 0.3)
        view.addSubview(overlayDimLayer)
        
        retreatButton.addTarget(self, action: #selector(dismissInterface), for: .touchUpInside)
        view.addSubview(retreatButton)
        
        titleDisplayLabel.text = "Select Difficulty"
        titleDisplayLabel.font = UIFont.systemFont(ofSize: 40, weight: .black)
        titleDisplayLabel.textColor = .white
        titleDisplayLabel.textAlignment = .center
        titleDisplayLabel.shadowColor = .black
        titleDisplayLabel.shadowOffset = CGSize(width: 0, height: 2)
        view.addSubview(titleDisplayLabel)
        
        subtitleDisplayLabel.text = "Choose your challenge"
        subtitleDisplayLabel.font = UIFont.systemFont(ofSize: 18, weight: .medium)
        subtitleDisplayLabel.textColor = UIColor(white: 1.0, alpha: 0.8)
        subtitleDisplayLabel.textAlignment = .center
        view.addSubview(subtitleDisplayLabel)
        
        easyDifficultyButton.addTarget(self, action: #selector(startGameWithEasy), for: .touchUpInside)
        view.addSubview(easyDifficultyButton)
        
        normalDifficultyButton.addTarget(self, action: #selector(startGameWithNormal), for: .touchUpInside)
        view.addSubview(normalDifficultyButton)
        
        hardDifficultyButton.addTarget(self, action: #selector(startGameWithHard), for: .touchUpInside)
        view.addSubview(hardDifficultyButton)
    }
    
    func establishConstraintLayout() {
        backgroundVisualLayer.translatesAutoresizingMaskIntoConstraints = false
        overlayDimLayer.translatesAutoresizingMaskIntoConstraints = false
        retreatButton.translatesAutoresizingMaskIntoConstraints = false
        titleDisplayLabel.translatesAutoresizingMaskIntoConstraints = false
        subtitleDisplayLabel.translatesAutoresizingMaskIntoConstraints = false
        easyDifficultyButton.translatesAutoresizingMaskIntoConstraints = false
        normalDifficultyButton.translatesAutoresizingMaskIntoConstraints = false
        hardDifficultyButton.translatesAutoresizingMaskIntoConstraints = false
        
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
            
            titleDisplayLabel.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 80),
            titleDisplayLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            
            subtitleDisplayLabel.topAnchor.constraint(equalTo: titleDisplayLabel.bottomAnchor, constant: 8),
            subtitleDisplayLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            
            easyDifficultyButton.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            easyDifficultyButton.centerYAnchor.constraint(equalTo: view.centerYAnchor, constant: -80),
            easyDifficultyButton.widthAnchor.constraint(equalToConstant: 280),
            easyDifficultyButton.heightAnchor.constraint(equalToConstant: 100),
            
            normalDifficultyButton.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            normalDifficultyButton.topAnchor.constraint(equalTo: easyDifficultyButton.bottomAnchor, constant: 20),
            normalDifficultyButton.widthAnchor.constraint(equalToConstant: 280),
            normalDifficultyButton.heightAnchor.constraint(equalToConstant: 100),
            
            hardDifficultyButton.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            hardDifficultyButton.topAnchor.constraint(equalTo: normalDifficultyButton.bottomAnchor, constant: 20),
            hardDifficultyButton.widthAnchor.constraint(equalToConstant: 280),
            hardDifficultyButton.heightAnchor.constraint(equalToConstant: 100)
        ])
    }
    
    func initiateEntranceAnimation() {
        titleDisplayLabel.alpha = 0
        titleDisplayLabel.transform = CGAffineTransform(translationX: 0, y: -50)
        subtitleDisplayLabel.alpha = 0
        
        easyDifficultyButton.alpha = 0
        easyDifficultyButton.transform = CGAffineTransform(translationX: -300, y: 0)
        
        normalDifficultyButton.alpha = 0
        normalDifficultyButton.transform = CGAffineTransform(translationX: 300, y: 0)
        
        hardDifficultyButton.alpha = 0
        hardDifficultyButton.transform = CGAffineTransform(translationX: -300, y: 0)
        
        UIView.animate(withDuration: 0.6, delay: 0) {
            self.titleDisplayLabel.alpha = 1
            self.titleDisplayLabel.transform = .identity
            self.subtitleDisplayLabel.alpha = 1
        }
        
        UIView.animate(withDuration: 0.5, delay: 0.2, usingSpringWithDamping: 0.8, initialSpringVelocity: 0.3) {
            self.easyDifficultyButton.alpha = 1
            self.easyDifficultyButton.transform = .identity
        }
        
        UIView.animate(withDuration: 0.5, delay: 0.3, usingSpringWithDamping: 0.8, initialSpringVelocity: 0.3) {
            self.normalDifficultyButton.alpha = 1
            self.normalDifficultyButton.transform = .identity
        }
        
        UIView.animate(withDuration: 0.5, delay: 0.4, usingSpringWithDamping: 0.8, initialSpringVelocity: 0.3) {
            self.hardDifficultyButton.alpha = 1
            self.hardDifficultyButton.transform = .identity
        }
    }
    
    @objc func startGameWithEasy() {
        startGame(with: .easy)
    }
    
    @objc func startGameWithNormal() {
        startGame(with: .normal)
    }
    
    @objc func startGameWithHard() {
        startGame(with: .hard)
    }
    
    func startGame(with difficulty: GameDifficulty) {
        let gameViewController = GameViewController(difficulty: difficulty)
        gameViewController.modalPresentationStyle = .fullScreen
        present(gameViewController, animated: true)
    }
    
    @objc func dismissInterface() {
        dismiss(animated: true)
    }
}

class DifficultyButton: UIButton {
    
    let difficulty: GameDifficulty
    
    init(difficulty: GameDifficulty) {
        self.difficulty = difficulty
        super.init(frame: .zero)
        configureVisualStyle()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    func configureVisualStyle() {
        backgroundColor = difficulty.colorTheme
        layer.cornerRadius = 16
        layer.shadowColor = UIColor.black.cgColor
        layer.shadowOffset = CGSize(width: 0, height: 4)
        layer.shadowRadius = 8
        layer.shadowOpacity = 0.3
        
        let titleLabel = UILabel()
        titleLabel.text = difficulty.displayName
        titleLabel.font = UIFont.systemFont(ofSize: 28, weight: .bold)
        titleLabel.textColor = .white
        titleLabel.translatesAutoresizingMaskIntoConstraints = false
        addSubview(titleLabel)
        
        let detailLabel = UILabel()
        detailLabel.text = "\(difficulty.totalFragments) pieces"
        detailLabel.font = UIFont.systemFont(ofSize: 16, weight: .medium)
        detailLabel.textColor = UIColor(white: 1.0, alpha: 0.8)
        detailLabel.translatesAutoresizingMaskIntoConstraints = false
        addSubview(detailLabel)
        
        NSLayoutConstraint.activate([
            titleLabel.centerXAnchor.constraint(equalTo: centerXAnchor),
            titleLabel.centerYAnchor.constraint(equalTo: centerYAnchor, constant: -12),
            
            detailLabel.centerXAnchor.constraint(equalTo: centerXAnchor),
            detailLabel.topAnchor.constraint(equalTo: titleLabel.bottomAnchor, constant: 8)
        ])
        
        addTarget(self, action: #selector(triggerPressAnimation), for: .touchDown)
        addTarget(self, action: #selector(triggerReleaseAnimation), for: [.touchUpInside, .touchUpOutside])
    }
    
    @objc func triggerPressAnimation() {
        UIView.animate(withDuration: 0.1) {
            self.transform = CGAffineTransform(scaleX: 0.95, y: 0.95)
            self.alpha = 0.8
        }
    }
    
    @objc func triggerReleaseAnimation() {
        UIView.animate(withDuration: 0.1) {
            self.transform = .identity
            self.alpha = 1.0
        }
    }
}

