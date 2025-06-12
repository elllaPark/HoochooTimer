//
//  SettingViewController.swift
//  HoochooTimer
//
//  Created by 신희 on 2025-06-09.
//

import Cocoa

class SettingsViewController: NSTabViewController {
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        configure()
    }
    
    private func configure() {
        tabStyle = .toolbar
        canPropagateSelectedChildViewControllerTitle = true
        
        let general = GeneralSettingsController()
        let generalTabItem = NSTabViewItem(viewController: general)
        
        generalTabItem.label = "General"
        generalTabItem.image = NSImage(systemSymbolName: "gearshape", accessibilityDescription: nil)
        generalTabItem.view = GeneralSettingsView()
        
        let advanced = AdvancedSettingsController()
        let advancedlTabItem = NSTabViewItem(viewController: advanced)
        
        advancedlTabItem.label = "Advanced"
        advancedlTabItem.image = NSImage(systemSymbolName: "gearshape.2", accessibilityDescription: nil)
        
        addTabViewItem(generalTabItem)
        addTabViewItem(advancedlTabItem)
    }
}
//
//extension NSToolbarItem.Identifier {
//    static let general = NSToolbarItem.Identifier("com.hoochootimer.settings.general")
//    static let advanced = NSToolbarItem.Identifier("com.hoochootimer.settings.advanced")
//}
//
//class SettingsViewController: NSViewController, NSToolbarDelegate {
//    enum Pane: String {
//        case general
//        case advanced
//    }
//    
//    private var currentPane: Pane = .general {
//        didSet {
//            switchToPane(currentPane)
//            updateWindowTitle()
//            UserDefaults.standard.set(currentPane.rawValue, forKey: "LastSettingsPane")
//        }
//    }
//    
//    private func updateWindowTitle() {
//        window?.title = "\(currentPaneDisplayName)"
//    }
//    
//    private var currentPaneDisplayName: String {
//        switch currentPane {
//        case .general: return "General"
//        case .advanced: return "Advanced"
//        }
//    }
//    
//    private var generalView = GeneralSettingsView()
//    private var advancedView = AdvancedSettingsView()
//    
//    override func loadView() {
//        self.view = NSView(frame: NSRect(x: 0, y: 0, width: 500, height: 300))
//    }
//    
//    override func viewWillAppear() {
//        super.viewWillAppear()
//        setupToolbar()
//    }
//    
//    override func viewDidLoad() {
//        super.viewDidLoad()
//        restoreLastPane()
//    }
//    
//    private func switchToPane(_ pane: Pane) {
//        view.subviews.forEach { $0.removeFromSuperview() }
//        let contentView: NSView
//        switch pane {
//        case .general:
//            contentView = generalView
//        case .advanced:
//            contentView = advancedView
//        }
//        
//        contentView.frame = view.bounds
//        view.addSubview(contentView)
//    }
//    
//    private func setupToolbar() {
//        let toolbar = NSToolbar(identifier: "SettingsToolbar")
//        toolbar.delegate = self
//        toolbar.allowsUserCustomization = false
//        toolbar.displayMode = .iconAndLabel
//        view.window?.toolbar = toolbar
//    }
//    
//    private func restoreLastPane() {
//        let last = UserDefaults.standard.string(forKey: "LastSettingsPane")
//        currentPane = Pane(rawValue: last ?? "") ?? .general
//    }
//    
//    func toolbarAllowedItemIdentifiers(_ toolbar: NSToolbar) -> [NSToolbarItem.Identifier] {
//        return [.general, .advanced]
//    }
//    
//    func toolbarDefaultItemIdentifiers(_ toolbar: NSToolbar) -> [NSToolbarItem.Identifier] {
//        return [.general, .advanced]
//    }
//    
//    func toolbar(_ toolbar: NSToolbar, itemForItemIdentifier itemIdentifier: NSToolbarItem.Identifier, willBeInsertedIntoToolbar flag: Bool) -> NSToolbarItem? {
//        let item = NSToolbarItem(itemIdentifier: itemIdentifier)
//        switch itemIdentifier {
//        case .general:
//            item.label = "General"
//            item.image = NSImage(systemSymbolName: "gearshape", accessibilityDescription: nil)
//            item.target = self
//            item.action = #selector(selectGeneral)
//        case .advanced:
//            item.label = "Advanced"
//            item.image = NSImage(systemSymbolName: "gearshape.2", accessibilityDescription: nil)
//            item.target = self
//            item.action = #selector(selectAdvanced)
//        default:
//            return nil
//        }
//        return item
//    }
//    
//    @objc func selectGeneral() {
//        currentPane = .general
//    }
//
//    @objc func selectAdvanced() {
//        currentPane = .advanced
//    }
//    
//    
//    private var window: NSWindow? {
//        return self.view.window
//    }
//
//    private var appName: String {
//        return Bundle.main.object(forInfoDictionaryKey: "CFBundleName") as? String ?? "App"
//    }
//}
