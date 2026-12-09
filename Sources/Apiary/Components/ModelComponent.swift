//
//  ModelComponent.swift
//  Apiary
//
//  Created by Zack Brown on 09/12/2026.
//

import Euclid

public struct ModelComponent: @MainActor Component {
    
    public static let componentID: String = "model"
    
    public let mesh: Mesh?
    
    internal(set) public var isHidden: Bool
    
    public init(_ mesh: Mesh?,
                _ isHidden: Bool = false) {
        
        self.mesh = mesh
        self.isHidden = isHidden
    }
}
