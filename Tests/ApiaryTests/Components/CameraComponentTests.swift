//
//  CameraComponentTests.swift
//
//  Created by Zack Brown on 12/12/2026.
//

@testable import Apiary
import simd
import Testing

@MainActor
struct CameraComponentTests {
    
    // MARK: ID
    
    @Test
    func cameraComponentID() {
        
        #expect(CameraComponent.componentID == "camera")
    }
    
    // MARK: Default
    
    @Test
    func cameraComponentDefault() {
        
        let component = CameraComponent()
        
        #expect(component.viewport == .zero)
        
        #expect(component.near == 0.1)
        
        #expect(component.far == 100.0)
    }
    
    // MARK: Init
    
    @Test
    func cameraComponentInit() {
        
        let component = CameraComponent(.init(10.0, 6.0), 0.5, 50.0)
        
        #expect(component.viewport == SIMD2<Float>(10.0, 6.0))
        
        #expect(component.near == 0.5)
        
        #expect(component.far == 50.0)
    }
}
