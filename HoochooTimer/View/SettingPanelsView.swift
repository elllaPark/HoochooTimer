//
//  SettingPanelsView.swift
//  HoochooTimer
//
//  Created by 신희 on 2025-06-02.
//

import Cocoa

enum SettingType {
    case minutes(value: Int)
    case cycle(value: Int?)
}

class SettingPanelsView: NSView {
    // MARK: - Private Properties
    private let titleLabel = NSTextField(labelWithString: "")
    private let valueLabel = NSTextField(labelWithString: "")
    private let upButton = NSButton(image: .up, target: nil, action: nil)
    private let downButton = NSButton(image: .down, target: nil, action: nil)
    private var settingType: SettingType = .minutes(value: 25)
    private var isInternalUpdate: Bool = false
    
    // MARK: - Callback
    var onValueChanged: ((Int) -> Void)?
    
    private var value: Int = 25 {
        didSet {
            switch settingType {
            case .minutes:
                valueLabel.stringValue = "\(value)"
            case .cycle:
                valueLabel.stringValue = value == 0 ? "∞" : "\(value)"
            }
            if !isInternalUpdate {
                onValueChanged?(value)
            }
        }
    }
    
    init(title: String, setting: SettingType) {
        super.init(frame: .zero)
        titleLabel.stringValue = title
        self.settingType = setting
        switch setting {
        case .minutes(value: let value):
            self.value = value
            valueLabel.stringValue = "\(value)"
        case .cycle(value: let value):
            self.value = value ?? 0
            valueLabel.stringValue = value == nil ? "∞" : "\(value!)"
        }
        
        setupUI()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    private func setupUI() {
        wantsLayer = true
        layer?.backgroundColor = NSColor.lightGray.cgColor
        layer?.cornerRadius = 8
        
        titleLabel.font = NSFont.systemFont(ofSize: 16, weight: .black)
        titleLabel.alignment = .center
        titleLabel.frame = NSRect(x: 0, y: 70, width: 90, height: 20)
        addSubview(titleLabel)
        
        valueLabel.font = NSFont.monospacedDigitSystemFont(ofSize: 30, weight: .bold)
        valueLabel.alignment = .center
        valueLabel.frame = NSRect(x: 0, y: 40, width: 90, height: 30)
        addSubview(valueLabel)
        

        upButton.frame = NSRect(x: 20, y: 5, width: 20, height: 20)
        upButton.isBordered = false
        upButton.wantsLayer = true
        upButton.layer?.cornerRadius = 3
        upButton.imagePosition = .imageOnly
        upButton.target = self
        upButton.action = #selector(valueUp)
        addSubview(upButton)
        
        downButton.frame = NSRect(x: 50, y: 5, width: 20, height: 20)
        downButton.isBordered = false
        downButton.wantsLayer = true
        downButton.layer?.cornerRadius = 3
        downButton.imagePosition = .imageOnly
        downButton.target = self
        downButton.action = #selector(valueDown)
        addSubview(downButton)
        
        self.frame = NSRect(x: 0, y: 0, width: 90, height: 90)
    }
    
    @objc
    private func valueUp() {
        switch settingType {
        case .minutes:
            value += 1
        case .cycle:
            let newValue = (value == 0) ? 1 : value + 1
            value = newValue
        }
    }
    
    @objc
    private func valueDown() {
        switch settingType {
        case .minutes:
            if value > 1 {
                value -= 1
            }
        case .cycle:
            let newValue = max((value == 0 ? 1 : value) - 1, 0)
            value = newValue
        }
    }
    
    func setValue(_ newValue: Int) {
        isInternalUpdate = true
        value = newValue
        isInternalUpdate = false
    }
    
    func getValue() ->Int {
        return value
    }
}
