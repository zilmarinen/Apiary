//
//  HasBoundingVolume.swift
//  Apiary
//
//  Created by Zack Brown on 09/12/2026.
//

import Deltille
import Euclid

public protocol HasBoundingVolume: Entity {
    
    associatedtype T: Tile
    
    var boundingVolume: BoundingVolumeComponent<T> { get set }
}

public extension HasBoundingVolume {
    
    var boundingVolume: BoundingVolumeComponent<T> {
        
        get {
            
            guard let component = get(component: BoundingVolumeComponent<T>.self) else {
                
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

public extension HasBoundingVolume {
    
    func intersects(_: Bounds) -> Bool {
        
        true
    }
}
