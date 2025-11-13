//
//  StylizedButton.swift
//  Puzzles
//
//  Created by Zhao on 2025/11/8.
//

import UIKit

class StylizedButton: UIButton {
    
    enum ButtonAppearance {
        case primary
        case secondary
        case accent
    }
    
    let appearanceStyle: ButtonAppearance
    
    init(labelText: String, appearance: ButtonAppearance = .primary) {
        self.appearanceStyle = appearance
        super.init(frame: .zero)
        configureVisualStyle(labelText: labelText)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    func configureVisualStyle(labelText: String) {
        setTitle(labelText, for: .normal)
        titleLabel?.font = UIFont.systemFont(ofSize: 18, weight: .bold)
        layer.cornerRadius = 12
        layer.shadowColor = UIColor.black.cgColor
        layer.shadowOffset = CGSize(width: 0, height: 4)
        layer.shadowRadius = 8
        layer.shadowOpacity = 0.3
        
        switch appearanceStyle {
        case .primary:
            backgroundColor = UIColor(red: 0.3, green: 0.5, blue: 0.7, alpha: 0.9)
            setTitleColor(.white, for: .normal)
        case .secondary:
            backgroundColor = UIColor(red: 0.7, green: 0.3, blue: 0.4, alpha: 0.9)
            setTitleColor(.white, for: .normal)
        case .accent:
            backgroundColor = UIColor(red: 0.9, green: 0.7, blue: 0.2, alpha: 0.9)
            setTitleColor(.darkGray, for: .normal)
        }
        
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

class NavigationBackButton: UIButton {
    
    init() {
        super.init(frame: .zero)
        configureVisualElements()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    func configureVisualElements() {
        let configuration = UIImage.SymbolConfiguration(pointSize: 20, weight: .bold)
        let arrowImage = UIImage(systemName: "arrow.left.circle.fill", withConfiguration: configuration)
        setImage(arrowImage, for: .normal)
        tintColor = .white
        backgroundColor = UIColor(white: 0, alpha: 0.5)
        layer.cornerRadius = 22
        clipsToBounds = true
        
        addTarget(self, action: #selector(triggerPressAnimation), for: .touchDown)
        addTarget(self, action: #selector(triggerReleaseAnimation), for: [.touchUpInside, .touchUpOutside])
    }
    
    @objc func triggerPressAnimation() {
        UIView.animate(withDuration: 0.1) {
            self.transform = CGAffineTransform(scaleX: 0.9, y: 0.9)
        }
    }
    
    @objc func triggerReleaseAnimation() {
        UIView.animate(withDuration: 0.1) {
            self.transform = .identity
        }
    }
}

