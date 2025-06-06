//
//  ViewController.swift
//  HoochooTimer
//
//  Created by 신희 on 2025-06-02.
//

import Cocoa

class TimerViewController: NSViewController {
    private var timerSettingModel = TimerSetting(focusDuration: 25, restDuration: 5)
    private lazy var timer = TimerCycle(setting: timerSettingModel)
    
    private let toggleButton = AnimatedToggleButton(frame: NSRect(x: 275, y: 5, width: 35, height: 15))
    
    private let timerView = TimerView()
    
    private let timerSetting = NSTextField(labelWithString: "")
    private let startButton = NSButton(image: .playButton, target: nil, action: nil)
    private let stopButton = NSButton(image: .stopButton, target: nil, action: nil)
    
    private let focusInput = SettingPanelsView(title: "Focus", setting: SettingType.minutes(value: 25))
    private let breakInput = SettingPanelsView(title: "Break", setting: SettingType.minutes(value: 5))
    private let cycleInput = SettingPanelsView(title: "Cycle", setting: SettingType.cycle(value: nil))
    
    // Views
    private let topContainerView = NSView()
    private let timerContainerView = NSView()
    private let buttonContainerView = NSView()
    private let inputContainerView = NSView()
    
    // view size variables
    private let viewWidth: CGFloat = 330
    private let viewHeight: CGFloat = 320
    private let viewHeightShrinked: CGFloat = 210
    
    private let topAreaHeight: CGFloat = 25
    private let timerAreaHeight: CGFloat = 150
    private let buttonAreaHeight: CGFloat = 35
    private let inputAreaHeight: CGFloat = 110
    
    
    private var isRunning = false
    private var isInputPanelHidden = false
    
    override func loadView() {
        self.view = NSView(frame: NSRect(x: 0, y: 0, width: viewWidth, height: viewHeight))
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        connectModel()
        setupInputCallbacks()
        updateTimerSettingLabel()
    }
    
    private func setupUI() {
        setupTopArea()
        setupTimerArea()
        setupButtonArea()
        setupInputArea()
        
    }
    
    private func setupTopArea() {
        topContainerView.frame = NSRect(x: 0, y: (viewHeight - topAreaHeight), width: viewWidth, height: topAreaHeight)
        
        // slider toggle
        toggleButton.onToggle = { [weak self] isOn in
            guard let self = self else { return }
            guard !self.isRunning else { return }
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
        timerSetting.frame = NSRect(x: 20, y: 5, width: 150, height: 24)
        timerSetting.wantsLayer = true
        timerSetting.layer?.backgroundColor = .white
        timerSetting.layer?.cornerRadius = 13
        timerSetting.isEditable = false
        timerSetting.alignment = .center
        timerSetting.font = NSFont.systemFont(ofSize: 13, weight: .semibold)
        buttonContainerView.addSubview(timerSetting)
        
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
        focusInput.onValueChanged = { [weak self] _ in self?.updateTimerSettingLabel() }
        breakInput.onValueChanged = { [weak self] _ in self?.updateTimerSettingLabel() }
        cycleInput.onValueChanged = { [weak self] _ in self?.updateTimerSettingLabel() }
    }
    
    private func connectModel() {
        timer.onTick = { [weak self] remaining, phase in
            DispatchQueue.main.async {
                let phaseText: String? = {
                    switch phase {
                    case .focus:
                        return "Focus"
                    case .rest:
                        return "Break"
                    case .stop:
                        return "Start"
                    }
                }()
                self?.timerView.update(time: remaining, phase: phaseText)
            }
        }
        
        timer.onComplete = { [weak self] in
            DispatchQueue.main.async {
                self?.isRunning = false
                self?.toggleButton.setState(false)
                self?.setInputPanelVisibility(hidden: false)
                self?.toggleButton.isEnabled = true
            }
        }
    }
    
    private func applyToggleState(_ isOn: Bool) {
        guard toggleButton.getState() != isOn else { return }
        toggleButton.setState(isOn)
        setInputPanelVisibility(hidden: isOn)
    }
    
    private func setInputPanelVisibility(hidden: Bool, completion: (() ->Void)? = nil) {
        guard isInputPanelHidden != hidden else {
            print("first guard")
            completion?()
            return
        }
        isInputPanelHidden = hidden
        let newHeight: CGFloat = hidden ? viewHeightShrinked : viewHeight
        let delta = viewHeight - viewHeightShrinked
        
        guard let window = view.window else {
            print("second guard")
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
        timerSetting.stringValue = String(format: "🧠%02dm 🧘%02dm 🔁%@", focus, rest, myCycle.map { "\($0)" } ?? "∞")
        timerSettingModel = TimerSetting(focusDuration: focus, restDuration: rest, totalCycle: cycle)
    }
    
    @objc
    private func startPressed() {
        guard !isRunning else { return }
        // Update the setting model before starting the timer
        let focus = focusInput.getValue()
        let rest = breakInput.getValue()
        let cycle = cycleInput.getValue()
        timerSettingModel = TimerSetting(focusDuration: focus, restDuration: rest, totalCycle: cycle == 0 ? nil : cycle)
        timer.updateSetting(timerSettingModel)
        
        timer.start()
        isRunning = true
        applyToggleState(true)
        toggleButton.isEnabled = false
        
        print("Start pressed")
        print("toggle enabled: \(toggleButton.isEnabled)")
        print("toggle state: \(toggleButton.getState())")
        print("input hidden: \(inputContainerView.isHidden)\n")
        print("isHidden: \(isInputPanelHidden)\n")
    }
    
    @objc
    private func stopPressed() {
        guard isRunning else { return }
        timer.reset()
        isRunning = false
        timerView.update(time: 0, phase: "Start")
        toggleButton.isEnabled = true
        applyToggleState(false)
        
        print("Stop pressed")
        print("toggle enabled: \(toggleButton.isEnabled)")
        print("toggle state: \(toggleButton.getState())")
        print("input hidden: \(inputContainerView.isHidden)")
        print("isHidden: \(isInputPanelHidden)\n")
    }


    override var representedObject: Any? {
        didSet {
        }
    }
}

