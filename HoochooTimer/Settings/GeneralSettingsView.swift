//
//  GeneralSettingsView.swift
//  HoochooTimer
//
//  Created by 신희 on 2025-06-09.
//

import Cocoa

class GeneralSettingsView: NSView {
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
    
    override init(frame: NSRect) {
        super.init(frame: frame)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
}
