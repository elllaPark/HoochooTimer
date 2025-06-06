//
//  ProgressBarView.swift
//  HoochooTimer
//
//  Created by 신희 on 2025-06-06.
//

import Cocoa

class ProgressBarView: NSView {
    private let backgroundImageView = NSImageView()
    private let fillImageView = NSImageView()
    private let maskView = NSView()
    private let phaseLabel = NSTextField(labelWithString: "Start")
    
    var progress: CGFloat = 0 {
        didSet {
            updateProgress()
        }
    }
    
    override init(frame frameRect: NSRect) {
        super.init(frame: frameRect)
        setupViews()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    private func setupViews() {
        wantsLayer = true
        layer?.masksToBounds = true
        
        backgroundImageView.image = NSImage(named: "progressBarZero")
        backgroundImageView.frame = bounds
        backgroundImageView.autoresizingMask = [.width, .height]
        addSubview(backgroundImageView)
        
        maskView.wantsLayer = true
        maskView.layer?.backgroundColor = NSColor.black.cgColor
        maskView.frame = .zero
        
        fillImageView.image = NSImage(named: "progressBarFill")
        fillImageView.frame = bounds
        fillImageView.autoresizingMask = [.width, .height]
        fillImageView.wantsLayer = true
        fillImageView.layer?.mask = maskView.layer
        addSubview(fillImageView)
        
        phaseLabel.alignment = .center
        phaseLabel.font = NSFont.systemFont(ofSize: 12, weight: .medium)
        phaseLabel.textColor = .darkGray
        phaseLabel.backgroundColor = .clear
        phaseLabel.frame = bounds
        phaseLabel.autoresizingMask = [.width, .height]
        addSubview(phaseLabel)
        
    }
    
    private func updateProgress() {
        let width = bounds.width * min(max(progress, 0), 1)
        maskView.frame = CGRect(x: 0, y: 0, width: width, height: bounds.height)
    }
    
    func updatePhase(_ phase: String) {
        phaseLabel.stringValue = "\(phase)"
    }
    
}
