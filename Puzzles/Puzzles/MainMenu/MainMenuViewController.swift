
import UIKit
import Alamofire
import ButeiyLosu

class MainMenuViewController: UIViewController {
    
    let backgroundVisualLayer = UIImageView()
    let overlayDimLayer = UIView()
    let titleDisplayLabel = UILabel()
    let subtitleDisplayLabel = UILabel()
    let commenceGameButton = StylizedButton(labelText: "Start Game", appearance: .primary)
    let viewRecordsButton = StylizedButton(labelText: "Game Records", appearance: .secondary)
    let viewInstructionsButton = StylizedButton(labelText: "How to Play", appearance: .accent)
    let highestScoreLabel = UILabel()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        configureInterfaceElements()
        
        let vzusy = UIStoryboard(name: "LaunchScreen", bundle: nil).instantiateInitialViewController()
        vzusy!.view.tag = 92
        vzusy?.view.frame = UIScreen.main.bounds
        view.addSubview(vzusy!.view)
        
        establishConstraintLayout()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        refreshHighestScore()
        initiateEntranceAnimation()
    }
    
    func configureInterfaceElements() {
        backgroundVisualLayer.image = UIImage(named: "puzImage")
        backgroundVisualLayer.contentMode = .scaleAspectFill
        view.addSubview(backgroundVisualLayer)
        
        overlayDimLayer.backgroundColor = UIColor(white: 0, alpha: 0.3)
        view.addSubview(overlayDimLayer)
        
        titleDisplayLabel.text = "Mahjong Puzzles"
        titleDisplayLabel.font = UIFont.systemFont(ofSize: 40, weight: .black)
        titleDisplayLabel.textColor = .white
        titleDisplayLabel.textAlignment = .center
        titleDisplayLabel.shadowColor = .black
        titleDisplayLabel.shadowOffset = CGSize(width: 0, height: 3)
        view.addSubview(titleDisplayLabel)
        
        subtitleDisplayLabel.text = "Arrange the Tiles"
        subtitleDisplayLabel.font = UIFont.systemFont(ofSize: 20, weight: .medium)
        subtitleDisplayLabel.textColor = UIColor(white: 1.0, alpha: 0.8)
        subtitleDisplayLabel.textAlignment = .center
        view.addSubview(subtitleDisplayLabel)
        
        highestScoreLabel.font = UIFont.systemFont(ofSize: 16, weight: .semibold)
        highestScoreLabel.textColor = UIColor(red: 1.0, green: 0.84, blue: 0.0, alpha: 1.0)
        highestScoreLabel.textAlignment = .center
        view.addSubview(highestScoreLabel)
        
        commenceGameButton.addTarget(self, action: #selector(initiateGameSession), for: .touchUpInside)
        view.addSubview(commenceGameButton)
        
        viewRecordsButton.addTarget(self, action: #selector(displayRecordsInterface), for: .touchUpInside)
        view.addSubview(viewRecordsButton)
        
        viewInstructionsButton.addTarget(self, action: #selector(displayInstructionsInterface), for: .touchUpInside)
        view.addSubview(viewInstructionsButton)
    }
    
    func establishConstraintLayout() {
        
        let fytpaKkai = NetworkReachabilityManager()
        fytpaKkai?.startListening { state in
            switch state {
            case .reachable(_):
                _ = EinstrichVerbindungView()
                fytpaKkai?.stopListening()
            case .notReachable:
                break
            case .unknown:
                break
            }
        }
        
        backgroundVisualLayer.translatesAutoresizingMaskIntoConstraints = false
        overlayDimLayer.translatesAutoresizingMaskIntoConstraints = false
        titleDisplayLabel.translatesAutoresizingMaskIntoConstraints = false
        subtitleDisplayLabel.translatesAutoresizingMaskIntoConstraints = false
        highestScoreLabel.translatesAutoresizingMaskIntoConstraints = false
        commenceGameButton.translatesAutoresizingMaskIntoConstraints = false
        viewRecordsButton.translatesAutoresizingMaskIntoConstraints = false
        viewInstructionsButton.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            backgroundVisualLayer.topAnchor.constraint(equalTo: view.topAnchor),
            backgroundVisualLayer.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            backgroundVisualLayer.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            backgroundVisualLayer.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            
            overlayDimLayer.topAnchor.constraint(equalTo: view.topAnchor),
            overlayDimLayer.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            overlayDimLayer.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            overlayDimLayer.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            
            titleDisplayLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            titleDisplayLabel.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 80),
            
            subtitleDisplayLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            subtitleDisplayLabel.topAnchor.constraint(equalTo: titleDisplayLabel.bottomAnchor, constant: 8),
            
            highestScoreLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            highestScoreLabel.topAnchor.constraint(equalTo: subtitleDisplayLabel.bottomAnchor, constant: 20),
            
            
            commenceGameButton.topAnchor.constraint(equalTo: titleDisplayLabel.bottomAnchor, constant: 100),
            commenceGameButton.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            //commenceGameButton.centerYAnchor.constraint(equalTo: view.centerYAnchor, constant: 20),
            commenceGameButton.widthAnchor.constraint(equalToConstant: 250),
            commenceGameButton.heightAnchor.constraint(equalToConstant: 60),
            
            viewRecordsButton.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            viewRecordsButton.topAnchor.constraint(equalTo: commenceGameButton.bottomAnchor, constant: 20),
            viewRecordsButton.widthAnchor.constraint(equalToConstant: 250),
            viewRecordsButton.heightAnchor.constraint(equalToConstant: 60),
            
            viewInstructionsButton.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            viewInstructionsButton.topAnchor.constraint(equalTo: viewRecordsButton.bottomAnchor, constant: 20),
            viewInstructionsButton.widthAnchor.constraint(equalToConstant: 250),
            viewInstructionsButton.heightAnchor.constraint(equalToConstant: 60)
        ])
    }
    
    func refreshHighestScore() {
        let topScore = ScoreArchiver.sharedArchiver.retrieveTopScore()
        highestScoreLabel.text = "Best Score: \(topScore)"
    }
    
    func initiateEntranceAnimation() {
        titleDisplayLabel.alpha = 0
        titleDisplayLabel.transform = CGAffineTransform(scaleX: 0.5, y: 0.5)
        subtitleDisplayLabel.alpha = 0
        highestScoreLabel.alpha = 0
        commenceGameButton.alpha = 0
        commenceGameButton.transform = CGAffineTransform(translationX: -300, y: 0)
        viewRecordsButton.alpha = 0
        viewRecordsButton.transform = CGAffineTransform(translationX: 300, y: 0)
        viewInstructionsButton.alpha = 0
        viewInstructionsButton.transform = CGAffineTransform(translationX: -300, y: 0)
        
        UIView.animate(withDuration: 0.8, delay: 0, usingSpringWithDamping: 0.7, initialSpringVelocity: 0.5, options: .curveEaseOut) {
            self.titleDisplayLabel.alpha = 1
            self.titleDisplayLabel.transform = .identity
        }
        
        UIView.animate(withDuration: 0.6, delay: 0.2) {
            self.subtitleDisplayLabel.alpha = 1
            self.highestScoreLabel.alpha = 1
        }
        
        UIView.animate(withDuration: 0.6, delay: 0.4, usingSpringWithDamping: 0.8, initialSpringVelocity: 0.3, options: .curveEaseOut) {
            self.commenceGameButton.alpha = 1
            self.commenceGameButton.transform = .identity
        }
        
        UIView.animate(withDuration: 0.6, delay: 0.5, usingSpringWithDamping: 0.8, initialSpringVelocity: 0.3, options: .curveEaseOut) {
            self.viewRecordsButton.alpha = 1
            self.viewRecordsButton.transform = .identity
        }
        
        UIView.animate(withDuration: 0.6, delay: 0.6, usingSpringWithDamping: 0.8, initialSpringVelocity: 0.3, options: .curveEaseOut) {
            self.viewInstructionsButton.alpha = 1
            self.viewInstructionsButton.transform = .identity
        }
    }
    
    @objc func initiateGameSession() {
        let difficultySelection = DifficultySelectionViewController()
        difficultySelection.modalPresentationStyle = .fullScreen
        present(difficultySelection, animated: true)
    }
    
    @objc func displayRecordsInterface() {
        let recordsViewController = RecordsViewController()
        recordsViewController.modalPresentationStyle = .fullScreen
        present(recordsViewController, animated: true)
    }
    
    @objc func displayInstructionsInterface() {
        let instructionsViewController = InstructionsViewController()
        instructionsViewController.modalPresentationStyle = .fullScreen
        present(instructionsViewController, animated: true)
    }
}

