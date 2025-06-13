//
//  AdvancedSettingsController.swift
//  HoochooTimer
//
//  Created by 신희 on 2025-06-12.
//

import Cocoa

class AdvancedSettingsController: NSViewController {
    private let advancedView = AdvancedSettingsView()
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do view setup here.
        title = "Advanced"
        view.addSubview(advancedView)
    }
    
}
