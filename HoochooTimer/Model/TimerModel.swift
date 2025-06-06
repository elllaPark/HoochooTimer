//
//  TimerModel.swift
//  HoochooTimer
//
//  Created by 신희 on 2025-06-02.
//

import Foundation

enum TimePhase {
    case focus
    case rest
    case stop
}

class TimerCycle {
    private(set) var setting: TimerSetting
    private(set) var phase: TimePhase = .stop
    private(set) var completedCycles = 0
    
    private var timer: Timer?
    private var remainingTime: TimeInterval = 0
    private var lastPhase: TimePhase? = nil
    
    var onTick: ((TimeInterval, TimePhase) -> Void)?
    var onPhaseChange: ((TimePhase) -> Void)?
    var onComplete:(() -> Void)?
    
    init(setting: TimerSetting) {
        self.setting = setting
    }
    
    func start() {
        completedCycles = 0
        startPhase(.focus)
    }
    
    func stop() {
        timer?.invalidate()
        timer = nil
    }
    
    func reset() {
        stop()
        completedCycles = 0
        phase = .stop
        lastPhase = nil
        remainingTime = 0
        onPhaseChange?(phase)
    }
    
    func updateSetting(_ newSetting: TimerSetting) {
        self.setting = newSetting
    }
    
    
    private func startTimer() {
        tick()
        
        timer = Timer.scheduledTimer(withTimeInterval: 1.0, repeats: true) { [weak self] _ in
            guard let self else {
                return
            }
            self.remainingTime -= 1
            self.tick()
            
            if self.remainingTime <= 0 {
                self.stop()
                self.handlePhaseEnd()
            }
        }
    }
    
    
    private func startPhase(_ newPhase: TimePhase) {
        stop()
        
        phase = newPhase
        onPhaseChange?(newPhase)
        
        switch newPhase {
        case .focus:
            remainingTime = setting.focus
            startTimer()
        case .rest:
            remainingTime = setting.rest
            startTimer()
        case .stop:
            break
        }
    }
    
    private func tick() {
        onTick?(remainingTime, phase)
    }
    
    private func handlePhaseEnd() {
        switch self.phase {
        case .focus:
            completedCycles += 1
            lastPhase = .focus
            if let total = setting.cycle, completedCycles >= total {
                onComplete?()
            } else {
                startPhase(.rest)
            }
        case .rest:
            lastPhase = .rest
            startPhase(.focus)
        case .stop:
            stop()
        }
    }
    
}
