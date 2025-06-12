//
//  MiniMenuView.swift
//  HoochooTimer
//
//  Created by 신희 on 2025-06-05.
//

import Cocoa

class StatusView: NSView {
    
    // MARK: - Properties
    private var isRunning: Bool { SharedTimerDataModel.shared.timerCycle.isRunning }
    
    // MARK: - UI Components
    private let progressBar = ProgressBarView()
    private var cycleLabel = NSTextField(labelWithString: "∞")
    private let miniStartButton = NSButton()
    private let miniStopButton = NSButton()

    var onDoubleClick: (() ->Void)?
    private var clickCount = 0
    
    override init(frame frameRect: NSRect) {
        super.init(frame: frameRect)
        progressBarUI()
        cycleLabelUI()
        buttonsUI()
        setupObservers()
    }
    
    override func mouseDown(with event: NSEvent) {
        super.mouseDown(with: event)
        if event.clickCount == 2 {
            onDoubleClick?()
        }
    }
    
    private func setupObservers() {
        NotificationCenter.default.addObserver(self, selector: #selector(handleTick(_:)), name: .timerTicked, object: nil)
        NotificationCenter.default.addObserver(self, selector: #selector(handleComplete), name: .timerCompleted, object: nil)
        NotificationCenter.default.addObserver(self, selector: #selector(updatePhaseChange(_:)), name: .timerPhaseChanged, object: nil)
    }
    
    // MARK: - UI Configuration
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
    
    // MARK: - Actions
    @objc
    private func start() {
        guard !isRunning else { return }
        SharedTimerDataModel.shared.timerCycle.start()
    }
    
    @objc
    private func stop() {
        guard isRunning else { return }
        SharedTimerDataModel.shared.timerCycle.reset()
        print("mini stop")
    }
    
    // MARK: - Utility Methods
    private func showProgress(totalTime: TimeInterval, remainingTime: TimeInterval) {
        let total = max(totalTime, 1)
        let progress = 1.0 - (remainingTime / total)
        progressBar.progress = min(max(progress, 0), 1)
    }
    
    private func updateCycleNumber(completed: Int) {
        print("Calling showCycleNumber")
        print("Cycle setting:", SharedTimerDataModel.shared.setting.cycle ?? "∞")

        if let cycle = SharedTimerDataModel.shared.setting.cycle {
            let left = max(0, cycle - completed)
            cycleLabel.stringValue = "\(left)"
        } else {
            cycleLabel.stringValue = "∞"
        }
    }
    
    private func updatePhaseLabel(_ phase: TimePhase) {
        let phaseText = switch phase {
        case .focus:
            "Focus"
        case .rest:
            "Break"
        case .stop:
            "Start"
        }
        progressBar.updatePhase(phaseText)
    }
    
    // MARK: - Notification Handlers
    @objc
    private func handleTick(_ notification: Notification) {
        guard let userInfo = notification.userInfo,
              let total = userInfo["totalTime"] as? TimeInterval,
              let remaining = userInfo["remainingTime"] as? TimeInterval
        else { return }
        
        showProgress(totalTime: total, remainingTime: remaining)
    }
    
    @objc
    private func handleComplete() {
        progressBar.progress = 0
        progressBar.updatePhase("Start")
    }
    
    @objc
    private func updatePhaseChange(_ notification: Notification) {
        guard let userInfo = notification.userInfo,
              let phase = userInfo["phase"] as? TimePhase,
              let completed = userInfo["completedCycle"] as? Int
        else {return}
        updatePhaseLabel(phase)
        switch phase {
        case .focus:
            updateCycleNumber(completed: completed)
        case .rest:
            break
        case .stop:
            cycleLabel.stringValue = "∞"
            progressBar.progress = 0
        }
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
}
