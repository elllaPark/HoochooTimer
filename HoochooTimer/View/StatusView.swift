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
    //private let progressBar = ProgressBarView()
    private var cycleLabel = NSTextField(labelWithString: "∞")
    private let miniStartButton = NSButton()
    private let miniStopButton = NSButton()
    
    private let determinateBar = NSProgressIndicator()
    private let indeterminateBar: NSProgressIndicator = {
        let bar = NSProgressIndicator()
        bar.isIndeterminate = true
        bar.style = .bar
        bar.isDisplayedWhenStopped = false
        bar.translatesAutoresizingMaskIntoConstraints = false
        return bar
    }()
    

    var onDoubleClick: (() ->Void)?
    private var clickCount = 0
    
    override init(frame frameRect: NSRect) {
        super.init(frame: frameRect)
        progressViewUI()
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
    
    private func progressViewUI() {
        determinateBar.isIndeterminate = false
        determinateBar.style = .bar
        determinateBar.minValue = 0
        determinateBar.maxValue = 1.0
        determinateBar.doubleValue = 0
        determinateBar.isDisplayedWhenStopped = false
        determinateBar.translatesAutoresizingMaskIntoConstraints = false
        
        indeterminateBar.isIndeterminate = true
        indeterminateBar.style = .bar
        indeterminateBar.isDisplayedWhenStopped = false
        indeterminateBar.translatesAutoresizingMaskIntoConstraints = false
        
        addSubview(determinateBar)
        addSubview(indeterminateBar)
        NSLayoutConstraint.activate([
            determinateBar.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 15),
            determinateBar.topAnchor.constraint(equalTo: topAnchor, constant: 8),
            determinateBar.widthAnchor.constraint(equalToConstant: 140),
            determinateBar.heightAnchor.constraint(equalToConstant: 19),
            
            indeterminateBar.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 15),
            indeterminateBar.topAnchor.constraint(equalTo: topAnchor, constant: 8),
            indeterminateBar.widthAnchor.constraint(equalToConstant: 140),
            indeterminateBar.heightAnchor.constraint(equalToConstant: 19)
        ])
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
        let config = NSImage.SymbolConfiguration(pointSize: 21, weight: .medium)
        miniStartButton.frame = NSRect(x: self.frame.width - 65, y: 5, width: 25, height: 25)
        miniStartButton.image = NSImage(systemSymbolName: "play.circle", accessibilityDescription: "Start the timer")?.withSymbolConfiguration(config)
        miniStartButton.isBordered = false
        miniStartButton.imagePosition = .imageOnly
        miniStartButton.target = self
        miniStartButton.action = #selector(start)
        miniStartButton.isEnabled = true
        
        miniStopButton.frame = NSRect(x: self.frame.width - 35, y: 5, width: 25, height: 25)
        miniStopButton.image = NSImage(systemSymbolName: "stop.circle", accessibilityDescription: "Stop the timer")?.withSymbolConfiguration(config)
        miniStopButton.isBordered = false
        miniStopButton.imagePosition = .imageOnly
        miniStopButton.target = self
        miniStopButton.action = #selector(stop)
        miniStopButton.isEnabled = true
        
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
        determinateBar.isIndeterminate = false
        SharedTimerDataModel.shared.timerCycle.reset()
        print("mini stop")
    }
    
    // MARK: - Utility Methods
    private func showProgress(totalTime: TimeInterval, remainingTime: TimeInterval) {
        let total = max(totalTime, 1)
        let progress = 1.0 - (remainingTime / total)
        let clamped = min(max(progress, 0), 1)
        NSAnimationContext.runAnimationGroup{ context in
            context.duration = 0.25
            determinateBar.animator().doubleValue = clamped
        }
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
    
    // MARK: - Notification Handlers
    @objc
    private func handleTick(_ notification: Notification) {
        guard let userInfo = notification.userInfo,
              let total = userInfo["totalTime"] as? TimeInterval,
              let remaining = userInfo["remainingTime"] as? TimeInterval,
              let phase = userInfo["phase"] as? TimePhase
        else { return }
        
        switch phase {
        case .focus:
            showProgress(totalTime: total, remainingTime: remaining)
        case .rest:
            break
        case .stop:
            break
        }
    }
    
    @objc
    private func handleComplete() {
        determinateBar.doubleValue = 0
    }
    
    @objc
    private func updatePhaseChange(_ notification: Notification) {
        guard let userInfo = notification.userInfo,
              let phase = userInfo["phase"] as? TimePhase,
              let completed = userInfo["completedCycle"] as? Int
        else {return}
        switch phase {
        case .focus:
            indeterminateBar.stopAnimation(nil)
            indeterminateBar.isHidden = true
            determinateBar.isHidden = false
            updateCycleNumber(completed: completed)
        case .rest:
            determinateBar.isHidden = true
            indeterminateBar.isHidden = false
            indeterminateBar.startAnimation(nil)
        case .stop:
            indeterminateBar.stopAnimation(nil)
            indeterminateBar.isHidden = true
            determinateBar.isHidden = false
            cycleLabel.stringValue = "∞"
            determinateBar.doubleValue = 0
        }
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
}
