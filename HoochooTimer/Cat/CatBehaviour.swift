//
//  CatAnimationManager.swift
//  HoochooTimer
//
//  Created by 신희 on 2025-06-16.
//
import Cocoa

enum Pose: CaseIterable {
    case sitting, moving, sleeping, stretching, loafing, hanging, standing, headOnly, peek
}

struct PoseInfo {
    let min: TimeInterval
    let max: TimeInterval
    let movesWindow: Bool
}

let poseMap: [Pose: PoseInfo] = [
    .sitting: .init(min: 2, max: 4, movesWindow: false),
    .moving: .init(min: 3, max: 6, movesWindow: true),
    .sleeping: .init(min: 3, max: 5, movesWindow: false),
    .stretching: .init(min: 3, max: 3, movesWindow: false),
    .loafing: .init(min: 2, max: 4, movesWindow: false),
    .hanging: .init(min: 0, max: 0, movesWindow: false),
    .standing: .init(min: 1, max: 2, movesWindow: false),
    .headOnly: .init(min: 0, max: 0, movesWindow: true)
]

enum BehaviourState {
    case idle(pose:Pose)
    case sequence(type: MacroSequence, step: Int)
    case drag
    case click
}

//run: standing -> moving -> standing
//sleep: sitting -> loafing -> sleeping ->stretching
//stretch: loafing -> stretching
enum MacroSequence {
    case run, sleep, stretch
}

private let sequences: [MacroSequence: [Pose]] = [
    .run: [.standing, .moving, .standing],
    .sleep: [.sitting, .loafing, .sleeping, .stretching],
    .stretch: [.loafing, .stretching]
]

final class CatBehaviour: NSObject {
    enum Mode {
        case catOnly
        case catWithTimer
    }
    
    private(set) var mode: Mode {
        didSet { handleModeChange() }
    }
    
    private let engine: MovementEngine
    private unowned let catView: CatView
    
    private var state: BehaviourState = .idle(pose: .sitting)
    private var poseTimer: Timer?
    
    // MARK: - Init
    init(window: NSWindow, catView: CatView, mode: Mode) {
        self.engine = MovementEngine(window: window)
        self.catView = catView
        self.mode = mode
        super.init()
        self.engine.delegate = self
        
        catView.onClick = { [weak self] in self?.handleClick() }
        catView.onDrag = { [weak self] in self?.handleDrag() }
        catView.onDragEnd = { [weak self] in self?.handleDragEnd() }
        setupObservers()
        
    }
    
    private func setupObservers() {
        NotificationCenter.default.addObserver(
            self,
            selector: #selector(handleTimerPhaseChange(_:)),
            name: .timerPhaseChanged,
            object: nil)
        NotificationCenter.default.addObserver(
            self,
            selector: #selector(handleTimerComplete),
            name: .timerCompleted,
            object: nil)
    }
    
    //MARK: -Entry
    func begin() {
        scheduleCurrentState()
    }
    
    private func scheduleCurrentState() {
        poseTimer?.invalidate()
        
        switch state {
        case .idle(let pose):
            let info = poseMap[pose]!
            show(pose, moving: info.movesWindow)
            poseTimer = Timer.scheduledTimer(withTimeInterval: .random(in: info.min ... info.max), repeats: false) { [weak self] _ in
                self?.chooseNextIdle()
            }
        case .sequence(let type, let step):
            let list = sequences[type]!
            let pose = list[step]
            let info = poseMap[pose]!
            show(pose, moving: info.movesWindow)
            poseTimer = Timer.scheduledTimer(withTimeInterval: .random(in: info.min ... info.max), repeats: false) { [weak self] _ in
                guard let self = self else { return }
                if step+1 < list.count {
                    state = .sequence(type: type, step: step + 1)
                } else {
                    state = .idle(pose: .sitting)
                }
                self.scheduleCurrentState()
            }
        case .drag:
            show(.hanging)
        case .click:
            show(.headOnly, moving: true)
        }
    }
    
    private func handleModeChange() {
        switch mode {
        case .catOnly:
            begin()
        case .catWithTimer:
            
            break
        }
    }
    
    private func show(_ pose: Pose, moving: Bool = false) {
        if let img = image(for: pose) {
            catView.setCatImage(img)
            catView.imageView.animates = true
        }
        
        if moving {
            engine.defaultWalking()
        } else {
            engine.stop()
        }
    }
    
    private func chooseNextIdle() {
        switch state {
        case .idle(.sitting):
            state = [.idle(pose: .loafing), .idle(pose: .standing), .sequence(type: .run, step: 0)].randomElement()!
        case .idle(pose: .loafing):
            state = [.idle(pose: .sitting), .idle(pose: .standing), .sequence(type: .sleep, step: 0), .sequence(type: .stretch, step: 0)].randomElement()!
        case .idle(.standing):
            state = Bool.random() ? .idle(pose: .sitting) : .sequence(type: .run, step: 0)
        default:
            state = .idle(pose: .sitting)
        }
        scheduleCurrentState()
    }
    
    func setMode(_ newMode: Mode) {
        self.mode = newMode
    }
    
    
    // MARK: - Cat Only

    func spinItself() {
        guard let layer = catView.catLayer else { return }
        print("CAT: spin")
        state = .click
        scheduleCurrentState()
        layer.anchorPoint = CGPoint(x: 0.5, y: 0.5)
        layer.position = CGPoint(x: layer.bounds.midX, y: layer.bounds.midY)
        
        if layer.animation(forKey: "rotate") == nil {
            let rotation = CABasicAnimation(keyPath: "transform.rotation")
            rotation.fromValue = 0
            rotation.toValue = 2 * Double.pi
            rotation.duration = 2
            rotation.repeatCount = .infinity
            layer.add(rotation, forKey: "rotate")
        }
    }
    
    func stopSpin() {
        guard let layer = catView.catLayer else { return }
        state = .idle(pose: .sitting)
        scheduleCurrentState()
        print("CAT: spin stop")
        layer.removeAnimation(forKey: "rotate")
    }
    
    func handleClick() {
        guard let layer = catView.catLayer else { return }
        
        print("Cat clicked!")
        if layer.animation(forKey: "rotate") != nil {
            stopSpin()
            engine.stop()
        } else {
            spinItself()
        }
    }
    
    func handleDrag() {
        print("Cat Dragged!")
        engine.stop()
        state = .drag
        scheduleCurrentState()
    }
    
    func handleDragEnd() {
        print("Drag ended")
        state = .idle(pose: .standing)
        scheduleCurrentState()
    }
    
    private func image(for pose: Pose) -> NSImage? {
        let name: String
        switch pose {
        case .sitting:
            name = "pixCat_blinking"
        case .moving:
            name = engine.isMovingRight ? "pixCat_running_right" : "pixCat_running_left"
        case .sleeping:
            name = "pixCat_sleeping"
        case .stretching:
            name = "pixCat_stretching"
        case .loafing:
            name = "pixCat_loafing_blinking"
        case .hanging:
            return NSImage(named: "pixCat_hang")
        case .standing:
            if engine.isMovingRight {
                return NSImage(named: "pixCat_stand_right")
            }
            return NSImage(named: "pixCat_stand_left")
        case .headOnly:
            return NSImage(named: "pixCat_ball")
        case .peek:
            return NSImage(named: "pixCat_head")
        }
        guard let url = Bundle.main.url(forResource: name, withExtension: "gif"),
              let data = try? Data(contentsOf: url),
              let img = NSImage(data: data)
        else { return nil }
        
        return img
    }
    @objc
    private func handleTimerComplete() {
        print("CAT:timer completed")
    }
    
    @objc
    private func handleTimerPhaseChange(_ notification: Notification) {
        guard let userInfo = notification.userInfo,
              let phase = userInfo["phase"] as? TimePhase else { return }
        switch phase {
        case .focus:
            print("CAT:focusTime")
        case .rest:
            print("CAT:resttime")
        case .stop:
            print("CAT:stop")
        }
    }
}

extension CatBehaviour: MovementEngineDelegate {
    func movementEngine(_ engine: MovementEngine, didHitEdge edge: CGRectEdge) {
        scheduleCurrentState()
        engine.defaultWalking()
    }
}
