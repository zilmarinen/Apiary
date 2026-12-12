//
//  HasBoundingVolumeTests.swift
//
//  Created by Zack Brown on 12/12/2026.
//

@testable import Apiary
import Deltille
import Euclid
import Testing

@MainActor
struct HasBoundingVolumeTests {
    
    // MARK: Bounding Volume
    
    @Test
    func boundingVolumeSetter() {
        
        let entity = BoundedEntity()
        
        entity.clean()
        
        let component = BoundingVolumeComponent<Triangle>(Triangle(1, 0, -1),
                                                          Scale.chunk)
        
        entity.boundingVolume = component
        
        #expect(entity.boundingVolume.tile == Triangle(1, 0, -1))
        
        #expect(entity.boundingVolume.scale == Scale.chunk)
        
        #expect(entity.soilable.isDirty)
    }
    
    // MARK: Intersects
    
    @Test
    func intersects() {
        
        let entity = BoundedEntity()
        
        let bounds = Bounds(min: Vector.zero,
                            max: Vector(1.0, 1.0, 1.0))
        
        #expect(entity.intersects(bounds))
    }
}

@MainActor
final class BoundedEntity: Entity, HasBoundingVolume {
    
    var boundingVolume: BoundingVolumeComponent<Triangle> {
        
        get {
            
            guard let component = get(component: BoundingVolumeComponent<Triangle>.self) else {
                
                fatalError("Missing component for \(Self.self)")
            }
            
            return component
        }
        set {
            
            set(newValue)
            
            becomeDirty()
        }
    }
    
    init(_ tile: Triangle = Triangle.zero,
         _ scale: Scale = Scale.tile) {
        
        super.init()
        
        set(BoundingVolumeComponent(tile, scale))
    }
    
    required init(from decoder: any Decoder) throws {
        
        try super.init(from: decoder)
    }
}
