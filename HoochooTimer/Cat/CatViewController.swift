//
//  CatController.swift
//  HoochooTimer
//
//  Created by 신희 on 2025-06-06.
//

import Cocoa

class CatViewController: NSViewController {
    private let catsView = CatsView()
    private var animationManager: CatAnimationManager!
    
    private let defaultCat = "firstCat"
    
    var mode: CatMode = .catWithTimer {
        didSet {
            animationManager.setMode(mode)
        }
    }
    
    override func loadView() {
        self.view = NSView(frame: NSRect(x: 0, y: 0, width: 300, height: 300))
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupCatsView()
        catsView.onClick = { [weak self] name in
            self?.animationManager.clicked(name: name)
        }
        setupAnimationManager()
        addDefaultCat()
    }
    
    private func setupCatsView() {
        view.wantsLayer = true
        catsView.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(catsView)
        
        NSLayoutConstraint.activate([
            catsView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            catsView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            catsView.topAnchor.constraint(equalTo: view.topAnchor),
            catsView.bottomAnchor.constraint(equalTo: view.bottomAnchor)
        ])
    }
    
    private func setupAnimationManager() {
        animationManager = CatAnimationManager(catsView: catsView)
    }
    
    private func addDefaultCat() {
        guard let image = NSImage(named: "cat") else { return }
        catsView.addCat(named: defaultCat, image: image, size: CGSize(width: 200, height: 300))
        catsView.positionCat(named: defaultCat, at: CGPoint(x: 0, y: 0))
        catsView.showCat(named: defaultCat)
    }

}
