//
//  BoundingVolumeComponentTests.swift
//
//  Created by Zack Brown on 12/12/2026.
//

@testable import Apiary
import Deltille
import Testing

@MainActor
struct BoundingVolumeComponentTests {
    
    // MARK: ID
    
    @Test
    func boundingVolumeComponentIDs() {
        
        #expect(BoundingVolumeComponent<Triangle>.componentID == "triangle_bounds")
        
        #expect(BoundingVolumeComponent<Hexagon>.componentID == "hexagon_bounds")
    }
    
    // MARK: Init
    
    @Test
    func boundingVolumeComponentInit() {
        
        let component = BoundingVolumeComponent<Triangle>(Triangle(1, 2, -3),
                                                          .chunk)
        
        #expect(component.tile == Triangle(1, 2, -3))
        
        #expect(component.scale == .chunk)
    }
}
