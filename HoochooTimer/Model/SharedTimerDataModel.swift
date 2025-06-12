//
//  SharedTimerDataModel.swift
//  HoochooTimer
//
//  Created by 신희 on 2025-06-06.
//

import Foundation

class SharedTimerDataModel {
    static let shared = SharedTimerDataModel()
    
    private(set) var setting: TimerSetting
    let timerCycle: TimerCycle
    
    private init() {
        self.setting = TimerSetting(focusDuration: 25, restDuration: 5)
        self.timerCycle = TimerCycle(setting: setting)
    }
    
    func updateSetting(focus: Int, rest: Int, cycle: Int?) {
        let myCycle = (cycle == 0) ? nil : cycle
        let newSetting = TimerSetting(focusDuration: focus, restDuration: rest, totalCycle: myCycle)
        setting = newSetting
        timerCycle.updateSetting(newSetting)
    }
    
    func startTimer() {
        timerCycle.start()
    }
    
    func resetTimer() {
        timerCycle.reset()
    }
}
