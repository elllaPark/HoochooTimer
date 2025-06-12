//
//  CatController.swift
//  HoochooTimer
//
//  Created by 신희 on 2025-06-06.
//

import Cocoa

class CatViewController: NSViewController {
    private let catView = CatView()
    
    override func loadView() {
        self.view = NSView(frame: NSRect(x: 0, y: 0, width: 300, height: 300))
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupCatView()
    }

    
    private func setupCatView() {
        view.wantsLayer = true
        catView.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(catView)
        
        NSLayoutConstraint.activate([
            catView.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            catView.centerYAnchor.constraint(equalTo: view.centerYAnchor),
            catView.widthAnchor.constraint(equalToConstant: 100),
            catView.heightAnchor.constraint(equalToConstant: 300)
        ])
    }

}
