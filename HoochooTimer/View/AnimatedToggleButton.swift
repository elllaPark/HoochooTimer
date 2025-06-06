//
//  AnimatedToggleButton.swift
//  HoochooTimer
//
//  Created by 신희 on 2025-06-02.
//

import Cocoa

class AnimatedToggleButton: NSButton {
    private let circle = CALayer()
    private var isOn = false
    
    // Callback
    var onToggle: ((Bool) -> Void)?
    
    override init(frame frameRect: NSRect) {
        super.init(frame: frameRect)
        
        title = ""
        isBordered = false
        wantsLayer = true
        layer?.backgroundColor = NSColor.lightGray.cgColor
        setButtonType(.toggle)
        layer?.cornerRadius = frame.height / 2
        
        circle.backgroundColor = NSColor.white.cgColor
        circle.frame = CGRect(x: 2, y: 2, width: frame.height - 4, height: frame.height - 4)
        circle.cornerRadius = circle.frame.height / 2
        layer?.addSublayer(circle)
        
        target = self
        action = #selector(toggle)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    @objc
    private func toggle() {
        isOn.toggle()
        self.state = isOn ? .on : .off
        animateToggle()
        onToggle?(isOn)
    }
    
    private func animateToggle() {
        let newX = isOn ? bounds.width - circle.bounds.width - 2 : 2
        let animation = CABasicAnimation(keyPath: "position.x")
        animation.fromValue = circle.position.x
        animation.toValue = newX + circle.bounds.width / 2
        animation.duration = 0.2
        animation.timingFunction = CAMediaTimingFunction(name: .easeInEaseOut)
        circle.position.x = newX + circle.bounds.width / 2
        circle.add(animation, forKey: "position.x")
        
        layer?.backgroundColor = isOn ? NSColor.systemGreen.cgColor : NSColor.lightGray.cgColor
    }

    func setState(_ on: Bool) {
        guard isOn != on else { return }
        isOn = on
        self.state = on ? .on : .off
        circle.position.x = (on ? bounds.width - circle.bounds.width - 2 : 2) + circle.bounds.width / 2
        layer?.backgroundColor = on ? NSColor.systemGreen.cgColor : NSColor.lightGray.cgColor
    }
    
    func getState() -> Bool {
        isOn
    }
}
