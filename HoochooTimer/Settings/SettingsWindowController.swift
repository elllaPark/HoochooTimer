//
//  SettingsWindowController.swift
//  HoochooTimer
//
//  Created by 신희 on 2025-06-09.
//

import Cocoa

class SettingsWindowController: NSWindowController {
    
    init() {
        let settingsVC = SettingsViewController()

        let window = NSWindow(contentViewController: settingsVC)
        window.styleMask = [.titled, .closable]
        window.title = "Settings"
        window.setContentSize(NSSize(width: 500, height: 300))
        window.isMovableByWindowBackground = true
        window.isReleasedWhenClosed = false
        window.center()
        window.standardWindowButton(.zoomButton)?.isEnabled = false
        window.standardWindowButton(.miniaturizeButton)?.isEnabled = false

        super.init(window: window)
        self.windowFrameAutosaveName = "SettingsWindow"
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
}
