//
//  ViewController.swift
//  HoochooTimer
//
//  Created by 신희 on 2025-06-02.
//

import Cocoa

class TimerViewController: NSViewController {
    private var timer: TimerCycle { SharedTimerDataModel.shared.timerCycle }
    
    // MARK: - Properties
    private var isInputPanelHidden = false
//    private var isRunning: Bool { timer.isRunning }
    
    // MARK: - UI Elements
    private let toggleButton = AnimatedToggleButton(frame: NSRect(x: 275, y: 5, width: 35, height: 15))
    private let timerView = TimerView()
    private let timerSettingLabel = NSTextField(labelWithString: "")
    private let startButton = NSButton(image: .playButton, target: nil, action: nil)
    private let stopButton = NSButton(image: .stopButton, target: nil, action: nil)
    private let focusInput = SettingPanelsView(title: "Focus", setting: SettingType.minutes(value: 25))
    private let breakInput = SettingPanelsView(title: "Break", setting: SettingType.minutes(value: 5))
    private let cycleInput = SettingPanelsView(title: "Cycle", setting: SettingType.cycle(value: nil))
    
    private let topContainerView = NSView()
    private let timerContainerView = NSView()
    private let buttonContainerView = NSView()
    private let inputContainerView = NSView()
    
    // MARK: - View Size Variables
    private let viewWidth: CGFloat = 330
    private let viewHeight: CGFloat = 320
    private let viewHeightShrinked: CGFloat = 210
    private let topAreaHeight: CGFloat = 25
    private let timerAreaHeight: CGFloat = 150
    private let buttonAreaHeight: CGFloat = 35
    private let inputAreaHeight: CGFloat = 110
    
    // MARK: - Lifecycle
    override func loadView() {
        print("✅ TimerVIEWController loadView called")
        self.view = NSView(frame: NSRect(x: 0, y: 0, width: viewWidth, height: viewHeight))
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        setupInputCallbacks()
        updateTimerSettingLabel()
        setupObservers()
    }
    
    
    // MARK: - Setup Methods
    private func setupUI() {
        setupTopArea()
        setupTimerArea()
        setupButtonArea()
        setupInputArea()
        
    }
    
    private func setupObservers() {
        NotificationCenter.default.addObserver(self, selector: #selector(handleTick), name: .timerTicked, object: nil)
        NotificationCenter.default.addObserver(self, selector: #selector(handleComplete), name: .timerCompleted, object: nil)
        NotificationCenter.default.addObserver(self, selector: #selector(handlePhaseChange(_:)), name: .timerPhaseChanged, object: nil)
    }
   
    // MARK: - UI Configuration
    private func setupTopArea() {
        topContainerView.frame = NSRect(x: 0, y: (viewHeight - topAreaHeight), width: viewWidth, height: topAreaHeight)
        
        // slider toggle
        toggleButton.onToggle = { [weak self] isOn in
            guard let self = self else { return }
            guard !timer.isRunning else { return }
            self.setInputPanelVisibility(hidden: isOn) {
                print("toggle tapped")
                print("toggle enabled: \(self.toggleButton.isEnabled)")
                print("toggle state: \(self.toggleButton.getState())")
                print("input hidden: \(self.inputContainerView.isHidden)")
                print("isHidden: \(self.isInputPanelHidden)\n")
            }
        }
        topContainerView.addSubview(toggleButton)
        
        view.addSubview(topContainerView)
    }
    
    private func setupTimerArea() {
        timerContainerView.frame = NSRect(x: 0, y: (inputAreaHeight + buttonAreaHeight), width: viewWidth, height: timerAreaHeight)
        
        timerView.frame = NSRect(x: 20, y: 0, width: 290, height: 150)
        timerView.wantsLayer = true
        timerView.layer?.backgroundColor = .white
        timerView.layer?.cornerRadius = 10
        timerContainerView.addSubview(timerView)
        
        view.addSubview(timerContainerView)
    }
    
    private func setupButtonArea() {
        buttonContainerView.frame = NSRect(x: 0, y: inputAreaHeight, width: viewWidth, height: buttonAreaHeight)
        
        // TimerSetting
        timerSettingLabel.frame = NSRect(x: 20, y: 5, width: 150, height: 24)
        timerSettingLabel.wantsLayer = true
        timerSettingLabel.layer?.backgroundColor = .white
        timerSettingLabel.layer?.cornerRadius = 13
        timerSettingLabel.isEditable = false
        timerSettingLabel.alignment = .center
        timerSettingLabel.font = NSFont.systemFont(ofSize: 13, weight: .semibold)
        buttonContainerView.addSubview(timerSettingLabel)
        
        configureButton(startButton, action: #selector(startPressed), x: 245)
        configureButton(stopButton, action: #selector(stopPressed), x: 280)
        
        view.addSubview(buttonContainerView)
    }
    
    private func configureButton(_ button: NSButton, action: Selector, x: CGFloat) {
        button.frame = NSRect(x: x, y: 5, width: 30, height: 25)
        button.isBordered = false
        button.wantsLayer = true
        button.layer?.backgroundColor = .clear
        button.imagePosition = .imageOnly
        button.target = self
        button.action = action
        buttonContainerView.addSubview(button)
    }
    
    private func setupInputArea() {
        // Setting panels
        inputContainerView.frame = NSRect(x: 0, y: 0, width: viewWidth, height: inputAreaHeight)
        
        [focusInput, breakInput, cycleInput].enumerated().forEach { index, view in
            view.frame = NSRect(x: CGFloat(20 + index * 100), y: 15, width: 90, height: 90)
            inputContainerView.addSubview(view)
        }
        
        view.addSubview(inputContainerView)
    }
    
    private func setupInputCallbacks() {
        focusInput.onValueChanged = { [weak self] _ in
            self?.updateTimerSettingLabel()
            self?.updateSettings()
        }
        breakInput.onValueChanged = { [weak self] _ in
            self?.updateTimerSettingLabel()
            self?.updateSettings()
        }
        cycleInput.onValueChanged = { [weak self] _ in
            self?.updateTimerSettingLabel()
            self?.updateSettings()
        }
    }

    // MARK: - Actions
    @objc
    private func startPressed() {
        guard !timer.isRunning else { return }
        SharedTimerDataModel.shared.startTimer()
        applyToggleState(true)
        toggleButton.isEnabled = false
    }
    
    @objc
    private func stopPressed() {
        guard timer.isRunning else { return }
        SharedTimerDataModel.shared.resetTimer()
        timerView.update(time: 0, phase: "Start")
        toggleButton.isEnabled = true
        applyToggleState(false)
    }
    
    // MARK: - Utility Methods
    private func updateSettings() {
        let focus = focusInput.getValue()
        let rest = breakInput.getValue()
        let cycle = cycleInput.getValue()
        SharedTimerDataModel.shared.updateSetting(focus: focus, rest: rest, cycle: cycle)
    }
    private func applyToggleState(_ isOn: Bool) {
        guard toggleButton.getState() != isOn else { return }
        toggleButton.setState(isOn)
        setInputPanelVisibility(hidden: isOn)
    }
    
    private func setInputPanelVisibility(hidden: Bool, completion: (() ->Void)? = nil) {
        guard isInputPanelHidden != hidden else {
            completion?()
            return
        }
        isInputPanelHidden = hidden
        let newHeight: CGFloat = hidden ? viewHeightShrinked : viewHeight
        let delta = viewHeight - viewHeightShrinked
        
        guard let window = view.window else {
            completion?()
            return
        }

        var frame = window.frame
        frame.origin.y += hidden ? delta : -delta
        frame.size.height += hidden ? -delta : delta
        inputContainerView.isHidden = hidden
        NSAnimationContext.runAnimationGroup({ context in
            context.duration = 0.3
            window.animator().setFrame(frame, display: true)
            topContainerView.animator().setFrameOrigin(CGPoint(x: 0, y: newHeight - topAreaHeight))
            timerContainerView.animator().setFrameOrigin(CGPoint(x: 0, y: hidden ? buttonAreaHeight : inputAreaHeight + buttonAreaHeight))
            buttonContainerView.animator().setFrameOrigin(CGPoint(x: 0, y: hidden ? 0 : inputAreaHeight))
        }, completionHandler: {
            completion?()
        })
    }
    
    private func updateTimerSettingLabel() {
        let focus = focusInput.getValue()
        let rest = breakInput.getValue()
        let cycle = cycleInput.getValue()
        let myCycle = cycle == 0 ? nil : cycle
        timerSettingLabel.stringValue = String(format: "🧠%02dm 🧘%02dm 🔁%@", focus, rest, myCycle.map { "\($0)" } ?? "∞")
    }
    
    // MARK: - Notification Handlers
    @objc
    private func handleTick(_ notification: Notification) {
        guard let userInfo = notification.userInfo,
              let remaining = userInfo["remainingTime"] as? TimeInterval,
              let phase = userInfo["phase"] as? TimePhase  else { return }
        let phaseText = switch phase {
            case .focus: "Focus"
            case .rest: "Break"
            case .stop: "Start"
        }
        timerView.update(time: remaining, phase: phaseText)
    }
    
    
    @objc
    private func handleComplete() {
        toggleButton.setState(false)
        setInputPanelVisibility(hidden: false)
        toggleButton.isEnabled = true
        timerView.phaseLabelString(phase: "Start")
    }
    
    @objc
    private func handlePhaseChange(_ notification: Notification) {
        guard let userInfo = notification.userInfo,
              let phase = userInfo["phase"] as? TimePhase else { return }
        switch phase {
        case .focus, .rest:
            applyToggleState(true)
            toggleButton.isEnabled = false
        case .stop:
            timerView.update(time: 0, phase: "Start")
            applyToggleState(false)
            toggleButton.setState(false)
            toggleButton.isEnabled = true
        }
    }
    


    override var representedObject: Any? {
        didSet {
        }
    }
}

