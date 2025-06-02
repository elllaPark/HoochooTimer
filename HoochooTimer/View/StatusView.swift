//
//  MiniMenuView.swift
//  HoochooTimer
//
//  Created by 신희 on 2025-06-05.
//

import Cocoa

class StatusView: NSView {
    private let progressBar = ProgressBarView()

    private var cycleLabel = NSTextField(labelWithString: "∞")
    
    private let miniStartButton = NSButton()
    private let miniStopButton = NSButton()
    
    override init(frame frameRect: NSRect) {
        super.init(frame: frameRect)
        progressBarUI()
        cycleLabelUI()
        buttonsUI()
        
    }
    
    private func progressBarUI() {
        progressBar.frame = NSRect(x: 10, y: 8, width: 140, height: 19)
        addSubview(progressBar)
    }
    
    private func cycleLabelUI() {
        cycleLabel.frame = NSRect(x: self.frame.width - 150, y: 10, width: 80, height: 15)
        cycleLabel.font = NSFont.systemFont(ofSize: 13, weight: .medium)
        cycleLabel.alignment = .center
        cycleLabel.textColor = .darkGray
        cycleLabel.backgroundColor = .clear
        
        addSubview(cycleLabel)
    }
    
    private func buttonsUI() {
        let config = NSImage.SymbolConfiguration(pointSize: 20, weight: .medium)
        miniStartButton.frame = NSRect(x: self.frame.width - 65, y: 5, width: 25, height: 25)
        miniStartButton.image = NSImage(systemSymbolName: "play.circle", accessibilityDescription: "Start the timer")?.withSymbolConfiguration(config)
        miniStartButton.isBordered = false
        miniStartButton.imagePosition = .imageOnly
        miniStartButton.target = self
        miniStartButton.action = #selector(start)
        
        miniStopButton.frame = NSRect(x: self.frame.width - 35, y: 5, width: 25, height: 25)
        miniStopButton.image = NSImage(systemSymbolName: "stop.circle", accessibilityDescription: "Stop the timer")?.withSymbolConfiguration(config)
        miniStopButton.isBordered = false
        miniStopButton.imagePosition = .imageOnly
        miniStopButton.target = self
        miniStopButton.action = #selector(stop)
        
        addSubview(miniStartButton)
        addSubview(miniStopButton)
    }
    
    
    private func showProgress() {
        
    }
    
    private func showCycleNumber() {
        
    }
    
    @objc
    private func start() {
        print("mini start")
    }
    
    @objc
    private func stop() {
        print("mini stop")
    }
    
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
}

