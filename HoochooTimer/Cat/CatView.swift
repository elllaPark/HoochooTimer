//
//  CatImageView.swift
//  HoochooTimer
//
//  Created by 신희 on 2025-06-16.
//

import Cocoa

class CatView: NSView {
    let imageView: NSImageView = {
        let iv = NSImageView()
        iv.wantsLayer = true
        iv.imageScaling = .scaleProportionallyUpOrDown
        iv.translatesAutoresizingMaskIntoConstraints = true
        return iv
    }()
    
    private var mouseDownEvent: NSEvent?
    private var isDragging = false
    private let dragThreshold: CGFloat = 4
    
    var onClick: (() -> Void)?
    var onDrag: (() -> Void)?
    var onDragEnd: (() -> Void)?
    
    // MARK: - Init
    
    override init(frame frameRect: NSRect) {
        super.init(frame: frameRect)
        wantsLayer = true
        addSubview(imageView)
        imageView.frame = bounds
        imageView.autoresizingMask = [.width, .height]
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    // MARK: - Public helpers
    
    func setCatImage(_ image: NSImage?) {
        imageView.image = image
        imageView.animates = true
    }
    
    var catLayer: CALayer? { imageView.layer }
    
    override func mouseDown(with event: NSEvent) {
        mouseDownEvent = event
        isDragging = false
    }
    
    override func mouseDragged(with event: NSEvent) {
        guard let start = mouseDownEvent else { return }
        
        let origin = start.locationInWindow
        let startOnScreen = start.window!.convertPoint(toScreen: origin)
        let nowOnScreen = NSEvent.mouseLocation
        
        let dx = nowOnScreen.x - startOnScreen.x
        let dy = nowOnScreen.y - startOnScreen.y
        
        if !isDragging && hypot(dx, dy) > dragThreshold {
            isDragging = true
            onDrag?()
            window?.performDrag(with: start)
        }
    }
    
    override func mouseUp(with event: NSEvent) {
        if !isDragging {
            onClick?()
        }
        if isDragging {
            onDragEnd?()
        }
        mouseDownEvent = nil
        isDragging = false
    }
}
