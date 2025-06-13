//
//  GeneralSettingsController.swift
//  HoochooTimer
//
//  Created by 신희 on 2025-06-12.
//

import Cocoa

class GeneralSettingsController: NSViewController {
    private let generalView = GeneralSettingsView()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do view setup here.
        title = "General"
        view.addSubview(generalView)
    }
    
}
