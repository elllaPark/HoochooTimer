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
    private(set) var isRunning: Bool = false
    
    private var timer: Timer?
    private var remainingTime: TimeInterval = 0
    private var lastPhase: TimePhase? = nil
    
    init(setting: TimerSetting) {
        self.setting = setting
    }
    
    func start() {
        completedCycles = 0
        transitionToPhase(.focus)
    }
    
    func stopByUser() {
        invalidateTimer()
        transitionToStopped()
    }
    
    
    func reset() {
        invalidateTimer()
        completedCycles = 0
        lastPhase = nil
        remainingTime = 0
        transitionToStopped()
    }
    
    func updateSetting(_ newSetting: TimerSetting) {
        if isRunning {
            reset()
        }
        self.setting = newSetting
        NotificationCenter.default.post(name: .updateTimerSetting, object: self)
    }
    
    
    private func startTimer() {
        isRunning = true
        tick()
        timer = Timer(timeInterval: 1.0, repeats: true) { [weak self] _ in
            self?.handleTickLogic()
        }
        RunLoop.current.add(timer!, forMode: .common)
    }
    
    private func handleTickLogic() {
        remainingTime -= 1
        
        if remainingTime <= 0 {
            tick()
            invalidateTimer()
            handlePhaseCompletion()
        } else {
            tick()
        }
    }
    
    private func transitionToPhase(_ newPhase: TimePhase) {
        invalidateTimer()
        phase = newPhase
        postPhaseChanged()
        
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
    
    private func transitionToStopped() {
        phase = .stop
        remainingTime = 0
        postPhaseChanged()
    }
    
    func invalidateTimer() {
        timer?.invalidate()
        timer = nil
        isRunning = false
    }
    
    private func tick() {
        let totalTime: TimeInterval = switch phase {
        case .focus: setting.focus
        case .rest: setting.rest
        case .stop: 0
        }
        NotificationCenter.default.post(
            name: .timerTicked,
            object: self,
            userInfo: [
                "totalTime": totalTime,
                "remainingTime": remainingTime,
                "phase": phase
            ]
        )
    }
    
    private func handlePhaseCompletion() {
        switch self.phase {
        case .focus:
            completedCycles += 1
            lastPhase = .focus
            if let total = setting.cycle, completedCycles >= total {
                transitionToStopped()
                NotificationCenter.default.post(name: .timerCompleted, object: self)
            } else {
                transitionToPhase(.rest)
            }
        case .rest:
            lastPhase = .rest
            transitionToPhase(.focus)
            
        case .stop:
            break
        }
    }
    
    private func postPhaseChanged() {
        NotificationCenter.default.post(
            name: .timerPhaseChanged,
            object: self,
            userInfo: [
                "phase": phase,
                "completedCycle": completedCycles
            ]
        )
    }
}
