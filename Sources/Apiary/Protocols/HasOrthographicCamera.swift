//
//  HasOrthographicCamera.swift
//  Apiary
//
//  Created by Zack Brown on 09/12/2026.
//

import Deltille
import Euclid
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
            
            becomeDirty()
        }
    }
}

public extension HasOrthographicCamera {
    
    // MARK: Bounds
    
    var bounds: Bounds {
        
        let halfSize = ortho.viewport / 2.0 / Float(grid.lattice)
        
        let min = Vector(Double(transform.position.x - halfSize.x),
                         Double(ortho.near),
                         Double(transform.position.z - halfSize.y))
        
        let max = Vector(Double(transform.position.x + halfSize.x),
                         Double(ortho.far),
                         Double(transform.position.z + halfSize.y))
        
        return .init(min: min,
                     max: max)
    }
    
    // MARK: Matrices
    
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
    
    // MARK: Tile
    
    var region: Triangle {
        
        let origin = Triangle(.init(transform.position),
                              Double(grid.lattice))
        
        return origin.transpose(.tile,
                                .region)
    }
}
