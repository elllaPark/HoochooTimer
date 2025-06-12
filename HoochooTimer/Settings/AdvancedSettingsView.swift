//
//  AdvancedSettingsView.swift
//  HoochooTimer
//
//  Created by 신희 on 2025-06-09.
//

import Cocoa

class AdvancedSettingsView: NSView {
    override init(frame: NSRect) {
        super.init(frame: frame)
        let label = NSTextField(labelWithString: "Advanced Settings")
        label.frame = NSRect(x: 20, y: 250, width: 200, height: 24)
        addSubview(label)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
}
