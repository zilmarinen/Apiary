//
//  Component.swift
//  Apiary
//
//  Created by Zack Brown on 09/12/2026.
//

@MainActor
public protocol Component: Codable {
    
    static var componentID: String { get }
    
    static func register()
}

public extension Component {
    
    static func register() {
        
        ComponentRegistry.register(component: self)
    }
}
