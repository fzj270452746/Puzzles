//
//  ScoreArchiver.swift
//  Puzzles
//
//  Created by Zhao on 2025/11/8.
//

import Foundation

struct GameRecordEntry: Codable {
    let achievementScore: Int
    let completionTimestamp: Date
    let puzzleDifficulty: String
    let durationElapsed: TimeInterval
    
    var formattedTimestamp: String {
        let formatter = DateFormatter()
        formatter.dateFormat = "MMM dd, yyyy HH:mm"
        return formatter.string(from: completionTimestamp)
    }
    
    var formattedDuration: String {
        let minutes = Int(durationElapsed) / 60
        let seconds = Int(durationElapsed) % 60
        return String(format: "%02d:%02d", minutes, seconds)
    }
}

class ScoreArchiver {
    static let sharedArchiver = ScoreArchiver()
    let storageIdentifier = "MahjongPuzzleRecords"
    
    func preserveRecord(_ entry: GameRecordEntry) {
        var currentRecords = retrieveAllRecords()
        currentRecords.append(entry)
        currentRecords.sort { $0.achievementScore > $1.achievementScore }
        
        if let encodedData = try? JSONEncoder().encode(currentRecords) {
            UserDefaults.standard.set(encodedData, forKey: storageIdentifier)
        }
    }
    
    func retrieveAllRecords() -> [GameRecordEntry] {
        guard let savedData = UserDefaults.standard.data(forKey: storageIdentifier),
              let decoded = try? JSONDecoder().decode([GameRecordEntry].self, from: savedData) else {
            return []
        }
        return decoded
    }
    
    func eraseAllRecords() {
        UserDefaults.standard.removeObject(forKey: storageIdentifier)
    }
    
    func eraseSpecificRecord(at indexPosition: Int) {
        var currentRecords = retrieveAllRecords()
        guard indexPosition < currentRecords.count else { return }
        currentRecords.remove(at: indexPosition)
        
        if let encodedData = try? JSONEncoder().encode(currentRecords) {
            UserDefaults.standard.set(encodedData, forKey: storageIdentifier)
        }
    }
    
    func retrieveTopScore() -> Int {
        let records = retrieveAllRecords()
        return records.first?.achievementScore ?? 0
    }
}

