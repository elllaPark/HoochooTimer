//
//  CatImageView.swift
//  HoochooTimer
//
//  Created by 신희 on 2025-06-16.
//

import Cocoa

class CatsView: NSView {
    private var catImageViews: [String: NSImageView] = [:]
    
    var onClick: ((String) ->Void)?
    
    override init(frame frameRect: NSRect) {
        super.init(frame: frameRect)
        wantsLayer = true
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    func getImageLayer(named name: String) ->CALayer? {
        guard let imageView = catImageViews[name] else { return nil }
        return imageView.layer
    }
    
    func addCat(named name: String, image: NSImage, size: CGSize = CGSize(width: 100, height: 100)) {
        guard catImageViews[name] == nil else { return }
        let imageView = NSImageView(image: image)
        imageView.frame = NSRect(origin: .zero, size: size)
        imageView.wantsLayer = true
        imageView.alphaValue = 0.0
        imageView.imageScaling = .scaleProportionallyDown
        imageView.translatesAutoresizingMaskIntoConstraints = false
        
        addSubview(imageView)
        catImageViews[name] = imageView
        
        NSLayoutConstraint.activate([
            imageView.widthAnchor.constraint(equalToConstant: size.width),
            imageView.heightAnchor.constraint(equalToConstant: size.height)
        ])
    }
    
    func removeCat(named name: String) {
        guard let view = catImageViews.removeValue(forKey: name) else { return }
        view.removeFromSuperview()
    }
    
    func showCat(named name: String, animated: Bool = true) {
        guard let view = catImageViews[name] else { return }
        if animated {
            NSAnimationContext.runAnimationGroup{ context in
                context.duration = 0.3
                view.animator().alphaValue = 1.0
            }
        } else {
            view.alphaValue = 1.0
        }
    }
    
    func hideCat(named name: String, animated: Bool = true) {
        guard let view = catImageViews[name] else { return }
        if animated {
            NSAnimationContext.runAnimationGroup{ context in
                context.duration = 0.3
                view.animator().alphaValue = 0.0
            }
        } else {
            view.alphaValue = 0.0
        }
    }
    
    func positionCat(named name: String, at point: CGPoint, animated: Bool = true) {
        guard let view = catImageViews[name] else { return }
        if animated {
            NSAnimationContext.runAnimationGroup{ context in
                context.duration = 0.5
                view.animator().setFrameOrigin(point)
            }
        } else {
            view.setFrameOrigin(point)
        }
    }
    
    override func mouseDown(with event: NSEvent) {
        let clickPoint = convert(event.locationInWindow, from: nil)
        
        for (name, view) in catImageViews {
            if view.frame.contains(clickPoint) {
                onClick?(name)
                break
            }
        }
    }
    
    
}
