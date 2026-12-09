//
//  SoilableComponent.swift
//  Apiary
//
//  Created by Zack Brown on 09/12/2026.
//

public struct SoilableComponent: @MainActor Component {
    
    public static let componentID: String = "soilable"
    
    public internal(set) var isDirty: Bool = false
    
    public init(_ isDirty: Bool = false) {
        
        self.isDirty = isDirty
    }
}

public extension SoilableComponent {
    
    mutating func becomeDirty() {
        
        guard !isDirty else { return }
        
        isDirty = true
    }
    
    mutating func clean() {
        
        guard isDirty else { return }
        
        isDirty = false
    }
}
