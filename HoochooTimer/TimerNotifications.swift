//
//  TimerNotifications.swift
//  HoochooTimer
//
//  Created by 신희 on 2025-06-10.
//

import Foundation

extension Notification.Name {
    // MARK: - Timer Notification
    static let timerTicked = Notification.Name("TimerTicked")
    
    static let timerPhaseChanged = Notification.Name("TimerPhaseChanged")
    
    static let timerCompleted = Notification.Name("TimerCompleted")
    
    static let updateTimerSetting = Notification.Name("UpdateTimerSetting")
    
    // MARK: - App Setting Notification
    static let updateAppSetting = Notification.Name("UpdateAppSetting")
}
