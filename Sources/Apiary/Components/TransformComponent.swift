//
//  TransformComponent.swift
//  Apiary
//
//  Created by Zack Brown on 09/12/2026.
//

import simd

public class TransformComponent: @MainActor Component {
    
    public static let componentID: String = "transform"
    
    public let position: SIMD3<Float>
    
    public init(_ position: SIMD3<Float> = .zero) {
        
        self.position = position
    }
}
