//
//  TimerSetting.swift
//  HoochooTimer
//
//  Created by 신희 on 2025-06-04.
//

import Foundation

struct TimerSetting {
    private let focusDuration: TimeInterval
    private let restDuration: TimeInterval
    private let totalCycle: Int?
    
    var focus: TimeInterval { focusDuration }
    var rest: TimeInterval { restDuration }
    var cycle: Int? { totalCycle }
    
    init(focusDuration: Int, restDuration: Int, totalCycle: Int? = nil) {
        self.focusDuration = TimeInterval(focusDuration * 60)
        self.restDuration = TimeInterval(restDuration * 60)
        self.totalCycle = totalCycle
    }
}
