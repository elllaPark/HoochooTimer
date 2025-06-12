//
//  CatWindowController.swift
//  HoochooTimer
//
//  Created by 신희 on 2025-06-09.
//

import Cocoa

class CatWindowController: NSWindowController {
    
    init() {
        let catVC = CatViewController()
        
        let window = NSWindow(
            contentRect: NSRect(x: 0, y: 0, width: 300, height: 300),
            styleMask: [.borderless],
            backing: .buffered,
            defer: false
        )
        window.contentViewController = catVC
        window.isOpaque = false
        window.backgroundColor = .clear
        window.level = .floating
        window.center()


        window.collectionBehavior = [.canJoinAllSpaces, .transient, .ignoresCycle]
        window.ignoresMouseEvents = false // if you want it to react to clicks
        window.hasShadow = false
        window.isMovableByWindowBackground = true

        super.init(window: window)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    func showCat() {
        self.showWindow(nil)
        window?.makeKeyAndOrderFront(nil)
        NSApp.activate(ignoringOtherApps: true)
    }
}
