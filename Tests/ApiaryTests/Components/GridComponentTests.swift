//
//  GridComponentTests.swift
//
//  Created by Zack Brown on 12/12/2026.
//

@testable import Apiary
import Testing

@MainActor
struct GridComponentTests {
    
    // MARK: ID
    
    @Test
    func gridComponentID() {
        
        #expect(GridComponent.componentID == "grid")
    }
    
    // MARK: Default
    
    @Test
    func gridComponentDefault() {
        
        let component = GridComponent()
        
        #expect(component.lattice == 1.0)
    }
    
    // MARK: Init
    
    @Test
    func gridComponentInit() {
        
        let component = GridComponent(2.0)
        
        #expect(component.lattice == 2.0)
    }
}
