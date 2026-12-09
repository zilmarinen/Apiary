//
//  HasOrthographicCamera.swift
//  Apiary
//
//  Created by Zack Brown on 09/12/2026.
//

import simd

public protocol HasOrthographicCamera: Camera {
    
    var ortho: CameraComponent { get }
}

public extension HasOrthographicCamera {
    
    var ortho: CameraComponent {
        
        get {
            
            guard let component = get(component: CameraComponent.self) else {
                
                fatalError("Missing component for \(Self.self)")
            }
            
            return component
        }
        set {
            
            set(newValue)
            
            soilable.becomeDirty()
        }
    }
}

public extension HasOrthographicCamera {
 
    var projection: simd_float4x4 {
            
        .init(ortho: ortho.viewport,
              near: ortho.near,
              far: ortho.far,
              lattice: Float(grid.lattice))
    }
    
    var view: simd_float4x4 {
        
        let eye: simd_float3 = .init(transform.position.x, ortho.far - ortho.near, transform.position.z)
        let target: simd_float3 = .init(transform.position.x, 0.0, transform.position.z)
        let up: simd_float3 = .init(0.0, 0.0, -1.0)
        
        return .init(lookAt: eye,
                     target: target,
                     up: up)
    }
    
    var viewProjection: simd_float4x4 {
        
        projection * view
    }
}
