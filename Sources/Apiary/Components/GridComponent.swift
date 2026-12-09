//
//  GridComponent.swift
//  Apiary
//
//  Created by Zack Brown on 09/12/2026.
//

public struct GridComponent: @MainActor Component {
    
    public static let componentID: String = "grid"
    
    public let lattice: Double
    
    public init(_ lattice: Double = 1.0) {
        
        self.lattice = lattice
    }
}
