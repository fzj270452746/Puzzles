//
//  RecordsViewController.swift
//  Puzzles
//
//  Created by Zhao on 2025/11/8.
//

import UIKit

class RecordsViewController: UIViewController {
    
    let backgroundVisualLayer = UIImageView()
    let overlayDimLayer = UIView()
    let retreatButton = NavigationBackButton()
    let titleDisplayLabel = UILabel()
    let recordsTableView = UITableView()
    let emptyStateLabel = UILabel()
    let clearAllButton = StylizedButton(labelText: "Clear All Records", appearance: .secondary)
    
    var gameRecords: [GameRecordEntry] = []
    
    override func viewDidLoad() {
        super.viewDidLoad()
        configureInterfaceElements()
        establishConstraintLayout()
        loadGameRecords()
    }
    
    func configureInterfaceElements() {
        backgroundVisualLayer.image = UIImage(named: "puzImage")
        backgroundVisualLayer.contentMode = .scaleAspectFill
        view.addSubview(backgroundVisualLayer)
        
        overlayDimLayer.backgroundColor = UIColor(white: 0, alpha: 0.3)
        view.addSubview(overlayDimLayer)
        
        retreatButton.addTarget(self, action: #selector(dismissInterface), for: .touchUpInside)
        view.addSubview(retreatButton)
        
        titleDisplayLabel.text = "Game Records"
        titleDisplayLabel.font = UIFont.systemFont(ofSize: 36, weight: .black)
        titleDisplayLabel.textColor = .white
        titleDisplayLabel.textAlignment = .center
        titleDisplayLabel.shadowColor = .black
        titleDisplayLabel.shadowOffset = CGSize(width: 0, height: 2)
        view.addSubview(titleDisplayLabel)
        
        recordsTableView.delegate = self
        recordsTableView.dataSource = self
        recordsTableView.backgroundColor = .clear
        recordsTableView.separatorStyle = .none
        recordsTableView.register(RecordTableCell.self, forCellReuseIdentifier: "RecordCell")
        view.addSubview(recordsTableView)
        
        emptyStateLabel.text = "No game records yet.\nStart playing to create records!"
        emptyStateLabel.font = UIFont.systemFont(ofSize: 20, weight: .medium)
        emptyStateLabel.textColor = .white
        emptyStateLabel.textAlignment = .center
        emptyStateLabel.numberOfLines = 0
        emptyStateLabel.isHidden = true
        view.addSubview(emptyStateLabel)
        
        clearAllButton.addTarget(self, action: #selector(confirmClearAllRecords), for: .touchUpInside)
        view.addSubview(clearAllButton)
    }
    
    func establishConstraintLayout() {
        backgroundVisualLayer.translatesAutoresizingMaskIntoConstraints = false
        overlayDimLayer.translatesAutoresizingMaskIntoConstraints = false
        retreatButton.translatesAutoresizingMaskIntoConstraints = false
        titleDisplayLabel.translatesAutoresizingMaskIntoConstraints = false
        recordsTableView.translatesAutoresizingMaskIntoConstraints = false
        emptyStateLabel.translatesAutoresizingMaskIntoConstraints = false
        clearAllButton.translatesAutoresizingMaskIntoConstraints = false
        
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
            
            recordsTableView.topAnchor.constraint(equalTo: titleDisplayLabel.bottomAnchor, constant: 30),
            recordsTableView.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            recordsTableView.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            recordsTableView.bottomAnchor.constraint(equalTo: clearAllButton.topAnchor, constant: -20),
            
            emptyStateLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            emptyStateLabel.centerYAnchor.constraint(equalTo: view.centerYAnchor),
            emptyStateLabel.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 40),
            emptyStateLabel.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -40),
            
            clearAllButton.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor, constant: -20),
            clearAllButton.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            clearAllButton.widthAnchor.constraint(equalToConstant: 250),
            clearAllButton.heightAnchor.constraint(equalToConstant: 50)
        ])
    }
    
    func loadGameRecords() {
        gameRecords = ScoreArchiver.sharedArchiver.retrieveAllRecords()
        
        if gameRecords.isEmpty {
            emptyStateLabel.isHidden = false
            recordsTableView.isHidden = true
            clearAllButton.isHidden = true
        } else {
            emptyStateLabel.isHidden = true
            recordsTableView.isHidden = false
            clearAllButton.isHidden = false
            recordsTableView.reloadData()
        }
    }
    
    @objc func dismissInterface() {
        dismiss(animated: true)
    }
    
    @objc func confirmClearAllRecords() {
        let alertController = UIAlertController(
            title: "Clear All Records",
            message: "Are you sure you want to delete all game records? This action cannot be undone.",
            preferredStyle: .alert
        )
        
        alertController.addAction(UIAlertAction(title: "Cancel", style: .cancel))
        alertController.addAction(UIAlertAction(title: "Clear", style: .destructive) { [weak self] _ in
            ScoreArchiver.sharedArchiver.eraseAllRecords()
            self?.loadGameRecords()
        })
        
        present(alertController, animated: true)
    }
}

extension RecordsViewController: UITableViewDelegate, UITableViewDataSource {
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return gameRecords.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "RecordCell", for: indexPath) as! RecordTableCell
        let record = gameRecords[indexPath.row]
        cell.configureWithRecord(record, rank: indexPath.row + 1)
        return cell
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 100
    }
    
    func tableView(_ tableView: UITableView, commit editingStyle: UITableViewCell.EditingStyle, forRowAt indexPath: IndexPath) {
        if editingStyle == .delete {
            ScoreArchiver.sharedArchiver.eraseSpecificRecord(at: indexPath.row)
            loadGameRecords()
        }
    }
    
    func tableView(_ tableView: UITableView, titleForDeleteConfirmationButtonForRowAt indexPath: IndexPath) -> String? {
        return "Delete"
    }
}

class RecordTableCell: UITableViewCell {
    
    let containerPanel = UIView()
    let rankLabel = UILabel()
    let scoreLabel = UILabel()
    let dateLabel = UILabel()
    let durationLabel = UILabel()
    
    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        configureInterfaceElements()
        establishConstraintLayout()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    func configureInterfaceElements() {
        backgroundColor = .clear
        selectionStyle = .none
        
        containerPanel.backgroundColor = UIColor(white: 1, alpha: 0.9)
        containerPanel.layer.cornerRadius = 12
        containerPanel.layer.shadowColor = UIColor.black.cgColor
        containerPanel.layer.shadowOffset = CGSize(width: 0, height: 2)
        containerPanel.layer.shadowRadius = 4
        containerPanel.layer.shadowOpacity = 0.3
        contentView.addSubview(containerPanel)
        
        rankLabel.font = UIFont.systemFont(ofSize: 32, weight: .black)
        rankLabel.textColor = .systemOrange
        rankLabel.textAlignment = .center
        containerPanel.addSubview(rankLabel)
        
        scoreLabel.font = UIFont.systemFont(ofSize: 24, weight: .bold)
        scoreLabel.textColor = .darkGray
        containerPanel.addSubview(scoreLabel)
        
        dateLabel.font = UIFont.systemFont(ofSize: 14, weight: .medium)
        dateLabel.textColor = .gray
        containerPanel.addSubview(dateLabel)
        
        durationLabel.font = UIFont.systemFont(ofSize: 14, weight: .medium)
        durationLabel.textColor = .gray
        containerPanel.addSubview(durationLabel)
    }
    
    func establishConstraintLayout() {
        containerPanel.translatesAutoresizingMaskIntoConstraints = false
        rankLabel.translatesAutoresizingMaskIntoConstraints = false
        scoreLabel.translatesAutoresizingMaskIntoConstraints = false
        dateLabel.translatesAutoresizingMaskIntoConstraints = false
        durationLabel.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            containerPanel.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 5),
            containerPanel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor),
            containerPanel.trailingAnchor.constraint(equalTo: contentView.trailingAnchor),
            containerPanel.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -5),
            
            rankLabel.leadingAnchor.constraint(equalTo: containerPanel.leadingAnchor, constant: 15),
            rankLabel.centerYAnchor.constraint(equalTo: containerPanel.centerYAnchor),
            rankLabel.widthAnchor.constraint(equalToConstant: 60),
            
            scoreLabel.leadingAnchor.constraint(equalTo: rankLabel.trailingAnchor, constant: 15),
            scoreLabel.topAnchor.constraint(equalTo: containerPanel.topAnchor, constant: 15),
            
            dateLabel.leadingAnchor.constraint(equalTo: rankLabel.trailingAnchor, constant: 15),
            dateLabel.topAnchor.constraint(equalTo: scoreLabel.bottomAnchor, constant: 5),
            
            durationLabel.leadingAnchor.constraint(equalTo: rankLabel.trailingAnchor, constant: 15),
            durationLabel.topAnchor.constraint(equalTo: dateLabel.bottomAnchor, constant: 5)
        ])
    }
    
    func configureWithRecord(_ record: GameRecordEntry, rank: Int) {
        rankLabel.text = "#\(rank)"
        scoreLabel.text = "Score: \(record.achievementScore)"
        dateLabel.text = record.formattedTimestamp
        durationLabel.text = "Duration: \(record.formattedDuration)"
        
        switch rank {
        case 1:
            rankLabel.textColor = .systemYellow
        case 2:
            rankLabel.textColor = .systemGray
        case 3:
            rankLabel.textColor = .systemBrown
        default:
            rankLabel.textColor = .systemOrange
        }
    }
}

