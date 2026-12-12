//
//  BoundingVolumeSystemTests.swift
//
//  Created by Zack Brown on 12/12/2026.
//

@testable import Apiary
import Deltille
import simd
import Testing

@MainActor
struct BoundingVolumeSystemTests {
    
    private let precision = 0.0001
    
    // MARK: Update
    
    @Test
    func boundingVolumeSystemUpdate() {
        
        let scene = Scene()
        
        let entity = Entity()
        
        entity.set(BoundingVolumeComponent<Triangle>(Triangle(1, 0, 0),
                                                     .tile))
        
        scene.add(child: entity)
        
        scene.update()
        
        let center = Triangle(1, 0, 0).center(.tile, 1.0)
        
        #expect(Double(entity.transform.position.x).isEqual(to: center.x, withPrecision: precision))
        
        #expect(Double(entity.transform.position.y).isEqual(to: center.y, withPrecision: precision))
        
        #expect(Double(entity.transform.position.z).isEqual(to: center.z, withPrecision: precision))
    }
    
    @Test
    func boundingVolumeSystemUpdateLattice() {
        
        let scene = Scene(2.0)
        
        let entity = Entity()
        
        entity.set(BoundingVolumeComponent<Triangle>(Triangle(1, 0, 0),
                                                     .tile))
        
        scene.add(child: entity)
        
        scene.update()
        
        let center = Triangle(1, 0, 0).center(.tile, 2.0)
        
        #expect(Double(entity.transform.position.z).isEqual(to: center.z, withPrecision: precision))
    }
    
    @Test
    func boundingVolumeSystemUpdateIgnoresOtherTiles() {
        
        let scene = Scene()
        
        let entity = Entity()
        
        entity.set(BoundingVolumeComponent<Hexagon>(Hexagon(1, 0, -1),
                                                    .tile))
        
        scene.add(child: entity)
        
        scene.update()
        
        #expect(entity.transform.position == .zero)
    }
}
