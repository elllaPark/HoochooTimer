//
//  SharedTimerDataModel.swift
//  HoochooTimer
//
//  Created by 신희 on 2025-06-06.
//

import Foundation

struct SharedTimerDataModel {
    private let phase: TimePhase
    private let settings: TimerSetting
    private let remainingTime: Int
    private let remainingCycle: Int
}
