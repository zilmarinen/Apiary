//
//  TransformComponentTests.swift
//
//  Created by Zack Brown on 12/12/2026.
//

@testable import Apiary
import simd
import Testing

@MainActor
struct TransformComponentTests {
    
    // MARK: ID
    
    @Test
    func transformComponentID() {
        
        #expect(TransformComponent.componentID == "transform")
    }
    
    // MARK: Default
    
    @Test
    func transformComponentDefault() {
        
        let component = TransformComponent()
        
        #expect(component.position == .zero)
    }
    
    // MARK: Init
    
    @Test
    func transformComponentInit() {
        
        let component = TransformComponent(.init(1.0, 2.0, 3.0))
        
        #expect(component.position == SIMD3<Float>(1.0, 2.0, 3.0))
    }
}
