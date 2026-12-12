//
//  ModelComponentTests.swift
//
//  Created by Zack Brown on 12/12/2026.
//

@testable import Apiary
import simd
import Testing

@MainActor
struct ModelComponentTests {
    
    // MARK: ID
    
    @Test
    func modelComponentID() {
        
        #expect(ModelComponent.componentID == "model")
    }
    
    // MARK: Default
    
    @Test
    func modelComponentDefault() {
        
        let component = ModelComponent()
        
        #expect(component.mesh == nil)
        
        #expect(component.isHidden == false)
    }
    
    // MARK: Init
    
    @Test
    func modelComponentInit() {
        
        let mesh = Mesh([Vertex(.zero, .zero)])
        
        let component = ModelComponent(mesh, true)
        
        #expect(component.mesh?.vertexCount == 1)
        
        #expect(component.isHidden)
    }
}
