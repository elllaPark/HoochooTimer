//
//  TimerWindowController.swift
//  HoochooTimer
//
//  Created by 신희 on 2025-06-11.
//

import Cocoa

class TimerWindowController: NSWindowController, NSWindowDelegate {
    
    init() {
        print("✅ TimerWindowController init called")
        let timerVC = TimerViewController()
        
        let window = NSWindow(
            contentRect: NSRect(x: 0, y: 0, width: 330, height: 320),
            styleMask: [.titled, .closable, .miniaturizable],
            backing: .buffered,
            defer: false
        )
        window.title = "HoochooTimer"
        window.contentViewController = timerVC
        window.center()
        window.titlebarAppearsTransparent = true
        
        super.init(window: window)
        self.shouldCascadeWindows = false
        self.window?.delegate = self
        self.window?.isReleasedWhenClosed = false
        self.window?.styleMask.remove(.resizable)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    func windowShouldClose(_ sender: NSWindow) -> Bool {
        sender.orderOut(nil)
        return false
    }
}
