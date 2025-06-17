//
//  GeneralSettingsController.swift
//  HoochooTimer
//
//  Created by 신희 on 2025-06-12.
//

import Cocoa

class GeneralSettingsController: NSViewController {
//    private let generalView = GeneralSettingsView()
    
    private let focusLabel = NSTextField(labelWithString: "Focus duration:")
    private let focusField = NSTextField()
    private let focusStepper = NSStepper()
    
    private let restLabel = NSTextField(labelWithString: "Break duration:")
    private let restField = NSTextField()
    private let restStepper = NSStepper()
    
    private let cycleLabel = NSTextField(labelWithString: "Number of Cycles")
    private let cycleField = NSTextField()
    private let cycleStepper = NSStepper()
    
    private let isInfinite = NSButton(checkboxWithTitle: "infinite cycle", target: nil, action: nil)
    
    private let saveButton = NSButton(title: "save", target: nil, action: nil)
    
    override func loadView() {
        self.view = NSView()
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        loadCurrentSettings()
    }
    private func setupUI() {
        // Label
        focusLabel.frame = NSRect(x: 20, y: 150, width: 100, height: 24)
        view.addSubview(focusLabel)
    
        // TextField
        focusField.frame = NSRect(x: 130, y: 150, width: 40, height: 24)
        focusField.alignment = .right
        view.addSubview(focusField)
        
        // Stepper
        focusStepper.frame = NSRect(x: 180, y: 150, width: 20, height: 24)
        focusStepper.minValue = 1
        focusStepper.maxValue = 90
        focusStepper.increment = 1
        focusStepper.target = self
//        focusStepper.action = #selector(stepperChanged(_:))
        view.addSubview(focusStepper)
        
        // Save Button
        saveButton.frame = NSRect(x: 200, y: 20, width: 80, height: 30)
        saveButton.target = self
//        saveButton.action = #selector(savePressed)
        view.addSubview(saveButton)
    }
    
    private func loadCurrentSettings() {
        let value = SettingsData.focusDuration
        focusField.stringValue = "\(value)"
        focusStepper.integerValue = value
    }
    
}
