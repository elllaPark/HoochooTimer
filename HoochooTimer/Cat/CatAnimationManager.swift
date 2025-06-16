//
//  CatAnimationManager.swift
//  HoochooTimer
//
//  Created by 신희 on 2025-06-16.
//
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
    // MARK: - Cat With Timer
    func startTimer() {}
    
    func transitionToFocus() {}
    
    func transitionToRest() {}
        
    func timerComplete() {}
    
    func timerStop() {}
    
    // MARK: - Cat Only
    
    func spinItself() {}
    
    func clicked() {}
    
    func dragAndDrop() {}
    
    func followMouse() {}
}
