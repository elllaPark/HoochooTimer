//
//  SettingsData.swift
//  HoochooTimer
//
//  Created by 신희 on 2025-06-16.
//
import Foundation

struct SettingsData {
    
    // MARK: - Keys
    private enum Keys {
        static let focusDuration = "focusDuration"
        static let restDuration = "restDuration"
        static let totalCycle = "totalCycle"
        static let isTimerEnabled = "isTimerEnabled"
        static let isCatEnabled = "isCatEnabled"
    }
    
    // MARK: - Default Values
    private static let defaults = UserDefaults.standard
    
    
    //MARK: - Settings Properties
    static var focusDuration: Int {
        get { defaults.integer(forKey: Keys.focusDuration) }
        set { defaults.set(newValue, forKey: Keys.focusDuration) }
    }
    
    static var restDuration: Int {
        get { defaults.integer(forKey: Keys.restDuration) }
        set { defaults.set(newValue, forKey: Keys.restDuration) }
    }
    
    static var totalCycle: Int {
        get { defaults.integer(forKey: Keys.totalCycle) }
        set { defaults.set(newValue, forKey: Keys.totalCycle) }
    }
    
    static var isTimerEnabled: Bool {
        get { defaults.bool(forKey: Keys.isTimerEnabled) }
        set { defaults.set(newValue, forKey: Keys.isTimerEnabled) }
    }
    
    static var isCatEnabled: Bool {
        get { defaults.bool(forKey: Keys.isCatEnabled) }
        set { defaults.set(newValue, forKey: Keys.isCatEnabled) }
    }
    
    static func resetAll() {
        defaults.removeObject(forKey: Keys.focusDuration)
        defaults.removeObject(forKey: Keys.restDuration)
        defaults.removeObject(forKey: Keys.isCatEnabled)
        defaults.removeObject(forKey: Keys.isTimerEnabled)
        defaults.removeObject(forKey: Keys.totalCycle)
    }
}

extension SettingsData {
    static func registerDefaults() {
        UserDefaults.standard.register(defaults: [
            "focusDuration": 25,
            "restDuration": 5,
            "totalCycle": 0,
            "isCatEnabled": true,
            "isTimerEnabled": true
        ])
    }
}
