//
//  HasTransformTests.swift
//
//  Created by Zack Brown on 12/12/2026.
//

@testable import Apiary
import simd
import Testing

@MainActor
struct HasTransformTests {
    
    // MARK: Transform
    
    @Test
    func transformSetter() {
        
        let entity = Entity()
        
        entity.clean()
        
        entity.transform = TransformComponent(.init(1.0, 2.0, 3.0))
        
        #expect(entity.transform.position == SIMD3<Float>(1.0, 2.0, 3.0))
        
        #expect(entity.soilable.isDirty)
    }
    
    // MARK: Matrix
    
    @Test
    func matrixTranslation() {
        
        let entity = Entity()
        
        let position: SIMD3<Float> = .init(1.0, 2.0, 3.0)
        
        entity.transform = TransformComponent(position)
        
        #expect(entity.matrix.translation == position)
    }
    
    @Test
    func matrixIdentityWhenZero() {
        
        let entity = Entity()
        
        #expect(entity.matrix == matrix_identity_float4x4)
    }
}
