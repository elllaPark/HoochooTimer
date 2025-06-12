//
//  TimerView.swift
//  HoochooTimer
//
//  Created by 신희 on 2025-06-02.
//

import Cocoa

class TimerView: NSView {
    private let label = NSTextField(labelWithString: "00:00")
    private let phaseLabel = NSTextField(labelWithString: "Start")
    
    override init(frame frameRect: NSRect) {
        super.init(frame: frameRect)
        
        phaseLabel.font = NSFont.systemFont(ofSize: 20, weight: .bold)
        phaseLabel.alignment = .center
        phaseLabel.isBezeled = false
        phaseLabel.drawsBackground = false
        phaseLabel.isEditable = false
        phaseLabel.isSelectable = false
        
        label.font = NSFont.monospacedDigitSystemFont(ofSize: 80, weight: .bold)
        label.textColor = .red
        label.alignment = .center
        label.isBezeled = false
        label.drawsBackground = false
        label.isEditable = false
        label.isSelectable = false
        
        addSubview(phaseLabel)
        addSubview(label)
    }
    
    override func layout() {
        super.layout()
        
        let phaseHeight: CGFloat = 30
        phaseLabel.frame = NSRect(x: 0, y: bounds.height - phaseHeight - 5, width: bounds.width, height: phaseHeight)
        label.frame = NSRect(x: 0, y: 0, width: bounds.width, height: bounds.height - phaseHeight - 5)
    }

    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    func update(time: TimeInterval, phase: String?) {
        let minutes = Int(time) / 60
        let seconds = Int(time) % 60
        label.stringValue = String(format: "%02d:%02d", minutes, seconds)
        
        if let phase {
            phaseLabelString(phase: phase)
        }
    }
    
    func phaseLabelString(phase: String) {
        phaseLabel.stringValue = phase
    }
}
