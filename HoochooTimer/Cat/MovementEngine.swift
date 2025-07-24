//
//  MovementEngine.swift
//  HoochooTimer
//
//  Created by 신희 on 2025-07-14.
//
import Cocoa

protocol MovementEngineDelegate: AnyObject {
    func movementEngine(_ engine: MovementEngine, didHitEdge edge: CGRectEdge)
}

final class MovementEngine {
    
    weak var delegate: MovementEngineDelegate?
    
    var speed: CGFloat = 2.6
    var directionDeg: CGFloat = 0 {
        didSet { radians = directionDeg * .pi / 180 }
    }
    
    private weak var window: NSWindow?
    private var radians: CGFloat = 0
    private var timer: Timer?
    
    // MARK: - Init & deinit
    init(window: NSWindow) {
        self.window = window
    }
    deinit {
        stop()
    }
    
    func stop() {
        timer?.invalidate()
        timer = nil
    }
    
    func turnToRandomAngle() {
        guard let window = window, let screenFrame = NSScreen.main?.visibleFrame
        else { return }
        var frame = window.frame
        var degrees = CGFloat(arc4random_uniform(360))
        
        repeat {
            degrees += 10.0
            let dx = cos(degrees * .pi / 180) * speed * 5
            let dy = sin(degrees * .pi / 180) * speed * 5
            frame.origin.x += dx
            frame.origin.y += dy
        } while !screenFrame.contains(frame)
        
        directionDeg = degrees.truncatingRemainder(dividingBy: 360)
        defaultWalking()
        
    }
    
    func defaultWalking() {
        let duration = TimeInterval(arc4random_uniform(3) + 1)
        startWalking(for: duration)
    }
    
    func startWalking(for duration: TimeInterval) {
        timer?.invalidate()
        let frameInterval: TimeInterval = 1.0 / 60.0
        var timeRemaining = duration
        
        timer = Timer.scheduledTimer(withTimeInterval: frameInterval, repeats: true) { [weak self] timer in
            guard let self = self, let window = self.window else {
                timer.invalidate()
                return
            }

            var origin = window.frame.origin
            let dx = cos(self.directionDeg * .pi / 180) * self.speed
            let dy = sin(self.directionDeg * .pi / 180) * self.speed
            origin.x += dx
            origin.y += dy

            let screenFrame = NSScreen.main?.visibleFrame ?? .zero
            var newFrame = window.frame
            newFrame.origin = origin

            if screenFrame.contains(newFrame) {
                window.setFrameOrigin(origin)
            } else {
                timer.invalidate()
                
                let hit = edge(for: newFrame, in: screenFrame)
                delegate?.movementEngine(self, didHitEdge: hit)
                
                turnToRandomAngle()
                return
            }

            timeRemaining -= frameInterval
            if timeRemaining <= 0 {
                timer.invalidate()
                delegate?.movementEngine(self, didHitEdge: .maxYEdge)
                turnToRandomAngle()
            }
        }
    }
    
    private func edge(for frame: NSRect, in screen: NSRect) -> CGRectEdge {
        if frame.minX < screen.minX { return .minXEdge}
        if frame.maxX > screen.maxX { return .maxXEdge}
        if frame.minY < screen.minY { return .minYEdge}
        return .maxYEdge
    }
}

extension MovementEngine {
    var isMovingRight: Bool {
        return cos(directionDeg * .pi / 180) >= 0
    }
}
