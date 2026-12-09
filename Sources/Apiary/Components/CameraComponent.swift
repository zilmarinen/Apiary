//
//  CameraComponent.swift
//  Apiary
//
//  Created by Zack Brown on 09/12/2026.
//

import simd

public struct CameraComponent: @MainActor Component {
    
    public static let componentID: String = "camera"
    
    public var viewport: SIMD2<Float>
    
    public let near: Float
    public let far: Float
    
    public init(_ viewport: SIMD2<Float> = .zero,
                _ near: Float = 0.1,
                _ far: Float = 100.0) {
        
        self.viewport = viewport
        
        self.near = near
        self.far = far
    }
}
