//
//  GeneralSettingsController.swift
//  HoochooTimer
//
//  Created by 신희 on 2025-06-12.
//

import Cocoa

class GeneralSettingsController: NSViewController {
    private let stackView = NSStackView()
    
    private let focusField = NSTextField()
    private let focusStepper = NSStepper()
    
    private let restField = NSTextField()
    private let restStepper = NSStepper()
    
    private let cycleField = NSTextField()
    private let cycleStepper = NSStepper()
    
    private let isCycleInfinite = NSButton(checkboxWithTitle: "infinite cycle", target: nil, action: nil)
    
    
    private let enableCat = NSButton(checkboxWithTitle: "Enable Cat", target: nil, action: nil)
    private let enableTimer = NSButton(checkboxWithTitle: "Enable Timer", target: nil, action: nil)
    
    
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
        stackView.orientation = .vertical
        stackView.alignment = .leading
        stackView.spacing = 12
        stackView.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(stackView)
        
        NSLayoutConstraint.activate([
            stackView.topAnchor.constraint(equalTo: view.topAnchor, constant: 20),
            stackView.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 40),
            stackView.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            stackView.bottomAnchor.constraint(lessThanOrEqualTo: view.bottomAnchor, constant: -20)
        ])
        
        stackView.addArrangedSubview(labeledStepperRow(label: "Focus Duration:", field: focusField, stepper: focusStepper))
        stackView.addArrangedSubview(labeledStepperRow(label: "Break Duration:", field: restField, stepper: restStepper))
        stackView.addArrangedSubview(labeledStepperRow(label: "Number of Cycles", field: cycleField, stepper: cycleStepper))
        stackView.addArrangedSubview(isCycleInfinite)

        stackView.addArrangedSubview(enableCat)
        stackView.addArrangedSubview(enableTimer)
        
        stackView.addArrangedSubview(saveButton)
        
        saveButton.target = self
        saveButton.action = #selector(savePressed)
    }
    
//    private func createSection(title: String, views: [NSView]) -> NSBox {
//        let innerStack = NSStackView(views: views)
//        innerStack.orientation = .vertical
//        innerStack.spacing = 8
//        innerStack.translatesAutoresizingMaskIntoConstraints = false
//        
//        let box = NSBox()
//        box.title = title
//        box.titleFont = NSFont.systemFont(ofSize: 13, weight: .semibold)
//        box.contentView = innerStack
//        box.boxType = .primary
//        box.cornerRadius = 6
//        box.translatesAutoresizingMaskIntoConstraints = false
//        
//        box.contentView?.addSubview(innerStack)
//        
//        NSLayoutConstraint.activate([
//            innerStack.topAnchor.constraint(equalTo: box.contentView!.topAnchor, constant: 10),
//            innerStack.leadingAnchor.constraint(equalTo: box.contentView!.leadingAnchor, constant: 10),
//            innerStack.trailingAnchor.constraint(equalTo: box.contentView!.trailingAnchor, constant: -10),
//            innerStack.bottomAnchor.constraint(equalTo: box.contentView!.bottomAnchor, constant: -10)
//        ])
//        
//        return box
//    }
    
    private func labeledStepperRow(label: String, field: NSTextField, stepper: NSStepper) ->NSStackView {
        let labelView = NSTextField(labelWithString: label)
        field.isEditable = true
        field.alignment = .right
        field.translatesAutoresizingMaskIntoConstraints = false
        field.widthAnchor.constraint(equalToConstant: 40).isActive = true
        
        stepper.minValue = 1
        stepper.maxValue = 60
        stepper.increment = 1
        stepper.target = self
        stepper.action = #selector(stepperChanged(_:))
        
        let row = NSStackView(views: [labelView, field, stepper])
        row.orientation = .horizontal
        row.spacing = 8
        
        return row
    }
    
    private func loadCurrentSettings() {
        focusField.stringValue = "\(SettingsData.focusDuration)"
        focusStepper.integerValue = SettingsData.focusDuration
        
        restField.stringValue = "\(SettingsData.restDuration)"
        restField.integerValue = SettingsData.restDuration
        
        
        cycleField.stringValue = SettingsData.totalCycle == 0 ? "∞" : "\(SettingsData.totalCycle)"
        cycleField.integerValue = SettingsData.totalCycle
        
        isCycleInfinite.state = SettingsData.totalCycle == 0 ? .on : .off
        
        enableCat.state = SettingsData.isCatEnabled ? .on : .off
        enableTimer.state = SettingsData.isTimerEnabled ? .on : .off
    }
        
    @objc
    private func stepperChanged(_ sender: NSStepper) {
        switch sender {
        case focusStepper:
            focusField.stringValue = "\(sender.integerValue)"
        case restStepper:
            restField.stringValue = "\(sender.integerValue)"
        case cycleStepper:
            cycleField.stringValue = "\(sender.integerValue)"
        default:
            break
        }
    }
    
    @objc
    private func savePressed() {
        let focus = Int(focusField.stringValue) ?? 25
        let rest = Int(restField.stringValue) ?? 5
        let cycle = isCycleInfinite.state == .on ? 0 : (Int(cycleField.stringValue) ?? 0)
        
        SettingsData.isCatEnabled = (enableCat.state == .on)
        SettingsData.isTimerEnabled = (enableTimer.state == .on)
        
        SharedTimerDataModel.shared.updateAndSaveSetting(focus: focus, rest: rest, cycle: cycle == 0 ? nil : cycle)
        
        NotificationCenter.default.post(
            name: .updateAppSetting,
            object: self,
            userInfo: [
                "isCatEnabled": (enableCat.state == .on),
                "isTimerEnabled": (enableTimer.state == .on)
            ])
    }
}
