//
//  SceneTests.swift
//
//  Created by Zack Brown on 12/12/2026.
//

@testable import Apiary
import Deltille
import Foundation
import Testing

@MainActor
struct SceneTests {
    
    // MARK: Init
    
    @Test
    func sceneCamera() {
        
        let scene = Scene()
        
        #expect(scene.children.contains(scene.camera))
        
        #expect(scene.camera.parent === scene)
        
        #expect(scene.camera.has(component: CameraComponent.self))
    }
    
    @Test
    func sceneCameraLattice() {
        
        let scene = Scene(2.0)
        
        #expect(scene.camera.grid.lattice == 2.0)
    }
    
    // MARK: Systems
    
    @Test
    func sceneDefaultSystem() {
        
        let scene = Scene()
        
        #expect(scene.get(system: BoundingVolumeSystem<Triangle>.self) != nil)
    }
    
    @Test
    func sceneSetGetRemoveSystem() {
        
        let scene = Scene()
        let log = CallLog()
        
        #expect(scene.get(system: RecordingSystem.self) == nil)
        
        scene.set(RecordingSystem(name: "test",
                                  log: log))
        
        #expect(scene.get(system: RecordingSystem.self) != nil)
        
        scene.remove(system: RecordingSystem.self)
        
        #expect(scene.get(system: RecordingSystem.self) == nil)
    }
    
    // MARK: Update
    
    @Test
    func sceneUpdateOrder() {
        
        let scene = Scene()
        
        let log = CallLog()
        
        scene.set(AlphaSystem(log: log))
        
        scene.set(BetaSystem(log: log))
        
        scene.update()
        
        #expect(log.calls == ["alpha", "beta"])
    }
    
    // MARK: Codable
    
    @Test
    func sceneCodableRoundTrip() throws {
        
        let scene = Scene(2.0)
        
        let entity = Entity()
        
        entity.set(ModelComponent(nil, true))
        
        scene.add(child: entity)
        
        let data = try JSONEncoder().encode(scene)
        
        let decoded = try JSONDecoder().decode(Scene.self,
                                               from: data)
        
        #expect(decoded.id == scene.id)
        
        #expect(decoded.grid.lattice == 2.0)
        
        #expect(decoded.camera.grid.lattice == 2.0)
        
        #expect(decoded.children.count == scene.children.count)
        
        if let entity = decoded.children.first(where: { $0.has(component: ModelComponent.self) }) {
            
            #expect(entity.parent === decoded)
            
            #expect(entity.get(component: ModelComponent.self)?.isHidden == true)
        }
    }
}
