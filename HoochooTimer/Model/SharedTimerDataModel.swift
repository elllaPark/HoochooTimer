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
        let focus = SettingsData.focusDuration
        let rest = SettingsData.restDuration
        let total = SettingsData.totalCycle
        let cycle = total == 0 ? nil : total
        self.setting = TimerSetting(focusDuration: focus, restDuration: rest, totalCycle: cycle)
        self.timerCycle = TimerCycle(setting: setting)
    }
    
    func updateSetting(focus: Int, rest: Int, cycle: Int?) {
        let myCycle = (cycle == 0) ? nil : cycle
        let newSetting = TimerSetting(focusDuration: focus, restDuration: rest, totalCycle: myCycle)
        setting = newSetting
        timerCycle.updateSetting(newSetting)
    }
    
    func updateAndSaveSetting(focus: Int, rest: Int, cycle: Int?) {
        updateSetting(focus: focus, rest: rest, cycle: cycle)
        SettingsData.focusDuration = focus
        SettingsData.restDuration = rest
        SettingsData.totalCycle = cycle ?? 0
    }
    
    func startTimer() {
        timerCycle.start()
    }
    
    func resetTimer() {
        timerCycle.reset()
    }
}
