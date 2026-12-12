//
//  ComponentCollectionTests.swift
//
//  Created by Zack Brown on 12/12/2026.
//

@testable import Apiary
import Deltille
import Foundation
import simd
import Testing

@MainActor
struct ComponentCollectionTests {
    
    // MARK: Set / Get / Has / Remove
    
    @Test
    func componentCollectionSetGetHasRemove() {
        
        let collection = ComponentCollection()
        
        #expect(collection.has(component: GridComponent.self) == false)
        
        collection.set(GridComponent(2.0))
        
        #expect(collection.has(component: GridComponent.self))
        
        #expect(collection.get(component: GridComponent.self)?.lattice == 2.0)
        
        collection.remove(component: GridComponent.self)
        
        #expect(collection.has(component: GridComponent.self) == false)
    }
    
    @Test
    func componentCollectionOverwrite() {
        
        let collection = ComponentCollection()
        
        collection.set(GridComponent(1.0))
        
        collection.set(GridComponent(2.0))
        
        #expect(collection.get(component: GridComponent.self)?.lattice == 2.0)
    }
    
    // MARK: Codable
    
    @Test
    func componentCollectionCodableRoundTrip() throws {
        
        let collection = ComponentCollection()
        
        collection.set(GridComponent(2.0))
        collection.set(TransformComponent(.init(1.0, 2.0, 3.0)))
        collection.set(ModelComponent(nil, true))
        collection.set(BoundingVolumeComponent<Triangle>(Triangle(1, 0, -1),
                                                         .chunk))
        
        let data = try JSONEncoder().encode(collection)
        
        let decoded = try JSONDecoder().decode(ComponentCollection.self,
                                               from: data)
        
        #expect(decoded.get(component: GridComponent.self)?.lattice == 2.0)
        
        #expect(decoded.get(component: TransformComponent.self)?.position == SIMD3<Float>(1.0, 2.0, 3.0))
        
        #expect(decoded.get(component: ModelComponent.self)?.isHidden == true)
        
        #expect(decoded.get(component: BoundingVolumeComponent<Triangle>.self)?.tile == Triangle(1, 0, -1))
        
        #expect(decoded.get(component: BoundingVolumeComponent<Triangle>.self)?.scale == .chunk)
    }
    
    @Test
    func componentCollectionDecodeUnknownID() {
        
        let json = Data(#" [{"id": "unknown", "value": {}}] "#.utf8)
        
        let decoded = try? JSONDecoder().decode(ComponentCollection.self,
                                                from: json)
        
        #expect(decoded == nil)
    }
}
