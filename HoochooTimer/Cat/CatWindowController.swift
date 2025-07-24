//
//  CatWindowController.swift
//  HoochooTimer
//
//  Created by 신희 on 2025-06-09.
//

import Cocoa

class CatWindowController: NSWindowController {
    // MARK: - Private properties
    private let catView = CatView()
    private var behaviour: CatBehaviour!
    
    // MARK: - Initialization
    init() {
        let window = NSWindow(
            contentRect: NSRect(x: 0, y: 0, width: 100, height: 100),
            styleMask: [.borderless],
            backing: .buffered,
            defer: false
        )
        window.isOpaque = false
        window.backgroundColor = .clear
        window.level = .floating
        window.center()
        window.collectionBehavior = [.canJoinAllSpaces, .transient, .ignoresCycle]
        window.ignoresMouseEvents = false
        window.hasShadow = false
        window.isMovable = true
        window.isMovableByWindowBackground = false
        
        window.contentView = catView
        
        super.init(window: window)
        
        catView.frame = window.contentView!.bounds
        catView.autoresizingMask = [.width, .height]
        
        let initialMode: CatBehaviour.Mode = SettingsData.isTimerEnabled ? .catWithTimer : .catOnly
        behaviour = CatBehaviour(window: window, catView: catView, mode: initialMode)
        behaviour.begin()
        
        catView.onClick = { [weak behaviour] in
            behaviour?.handleClick()
        }
        
        NotificationCenter.default.addObserver(self, selector: #selector(handleModeChange(_:)), name: .updateAppSetting, object: nil)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    // MARK: - Notification handling
    
    @objc
    private func handleModeChange(_ notification: Notification) {
        guard let userInfo = notification.userInfo,
              let enableTimer = userInfo["isTimerEnabled"] as? Bool else { return }
        
        behaviour.setMode(enableTimer ? .catWithTimer : .catOnly)
    }
    
    // MARK: - Public API
    
    func showCat() {
        showWindow(nil)
        window?.makeKeyAndOrderFront(nil)
        NSApp.activate(ignoringOtherApps: true)
    }
    
    deinit{
        NotificationCenter.default.removeObserver(self)
    }
    

}
