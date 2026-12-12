//
//  MeshTests.swift
//
//  Created by Zack Brown on 12/12/2026.
//

@testable import Apiary
import Foundation
import simd
import Testing

@MainActor
struct MeshTests {
    
    // MARK: Vertex Count
    
    @Test
    func meshVertexCount() {
        
        let mesh = Mesh([Vertex(.zero, .zero),
                         Vertex(.init(1.0, 0.0, 0.0), .zero)])
        
        #expect(mesh.vertexCount == 2)
    }
    
    // MARK: Is Empty
    
    @Test
    func meshIsEmpty() {
        
        #expect(Mesh([]).isEmpty)
        
        #expect(Mesh([Vertex(.zero, .zero)]).isEmpty == false)
    }
    
    // MARK: Length
    
    @Test
    func meshLength() {
        
        let mesh = Mesh([Vertex(.zero, .zero),
                         Vertex(.zero, .zero)])
        
        #expect(mesh.length == 2 * MemoryLayout<Vertex>.stride)
        
        #expect(Mesh([]).length == 0)
    }
    
    // MARK: Codable
    
    @Test
    func meshCodableRoundTrip() throws {
        
        let mesh = Mesh([Vertex(.init(1.0, 2.0, 3.0),
                                .init(1.0, 0.0, 0.0, 1.0))])
        
        let data = try JSONEncoder().encode(mesh)
        
        let decoded = try JSONDecoder().decode(Mesh.self,
                                               from: data)
        
        #expect(decoded.vertexCount == mesh.vertexCount)
        
        if let vertex = decoded.vertices.first {
            
            #expect(vertex.position == mesh.vertices[0].position)
            
            #expect(vertex.color == mesh.vertices[0].color)
        }
    }
}
