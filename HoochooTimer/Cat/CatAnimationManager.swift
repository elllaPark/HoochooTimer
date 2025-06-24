//
//  CatAnimationManager.swift
//  HoochooTimer
//
//  Created by 신희 on 2025-06-16.
//
import Cocoa

enum CatMode {
    case catOnly
    case catWithTimer
}

enum CatAnimationPhase {
    case start
    case focus
    case transitionToRest
    case rest
    case transitionToFocus
    case complete
    case stop
}

class CatAnimationManager {
    private weak var catsView: CatsView?
    private var mode: CatMode = SettingsData.isTimerEnabled ? .catWithTimer : .catOnly
    
    init(catsView: CatsView) {
        self.catsView = catsView
    }
    
    func setMode(_ newMode: CatMode) {
        self.mode = newMode
    }
    
    // MARK: - Cat With Timer
    func startTimer() {
        print("CAT: start timer")
    }
    
    func transitionToFocus() {
        print("CAT: transition to FOCUS")
    }
    
    func transitionToRest() {
        print("CAT: transition to REST")
    }
        
    func timerComplete() {
        print("CAT: timer COMPLETE")
    }
    
    func timerStop() {
        print("CAT: timer STOPPED")
    }
    
    // MARK: - Cat Only
    
    func spinItself(name: String) {
        guard let layer = catsView?.getImageLayer(named: name) else { return }
        print("CAT: spin")
        
        layer.anchorPoint = CGPoint(x: 0.5, y: 0.5)
        layer.position = CGPoint(x: layer.bounds.midX, y: layer.bounds.midY)
        
        if layer.animation(forKey: "rotate") == nil {
            let rotation = CABasicAnimation(keyPath: "transform.rotation")
            rotation.fromValue = 0
            rotation.toValue = 2 * Double.pi
            rotation.duration = 2
            rotation.repeatCount = .infinity
            layer.add(rotation, forKey: "rotate")
        }
    }
    
    func stopSpin(name: String) {
        guard let layer = catsView?.getImageLayer(named: name) else { return }
        print("CAT: spin stop")
        layer.removeAnimation(forKey: "rotate")
    }
    
    func clicked(name: String) {
        guard let layer = catsView?.getImageLayer(named: name) else { return }
        print("Cat clicked!")
        if layer.animation(forKey: "rotate") != nil {
            stopSpin(name: name)
        } else {
            spinItself(name: name)
        }
    }
    
    func dragAndDrop() {}
    
    func followMouse() {}
}
