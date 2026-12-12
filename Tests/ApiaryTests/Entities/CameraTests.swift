//
//  CameraTests.swift
//
//  Created by Zack Brown on 12/12/2026.
//

@testable import Apiary
import simd
import Testing

@MainActor
struct CameraTests {
    
    // MARK: Init
    
    @Test
    func cameraDefaultComponent() {
        
        let camera = Camera()
        
        #expect(camera.ortho.viewport == .zero)
        
        #expect(camera.ortho.near == 0.1)
        
        #expect(camera.ortho.far == 100.0)
    }
    
    @Test
    func cameraCustomLattice() {
        
        let camera = Camera(2.0)
        
        #expect(camera.grid.lattice == 2.0)
    }
    
    // MARK: Ortho
    
    @Test
    func cameraOrthoSetter() {
        
        let camera = Camera()
        
        camera.clean()
        
        camera.ortho = CameraComponent(.init(10.0, 6.0), 0.5, 50.0)
        
        #expect(camera.ortho.viewport == SIMD2<Float>(10.0, 6.0))
        
        #expect(camera.ortho.near == 0.5)
        
        #expect(camera.ortho.far == 50.0)
        
        #expect(camera.soilable.isDirty)
    }
}
