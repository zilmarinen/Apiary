//
//  VertexTests.swift
//
//  Created by Zack Brown on 12/12/2026.
//

@testable import Apiary
import Foundation
import simd
import Testing

@MainActor
struct VertexTests {
    
    // MARK: Init
    
    @Test
    func vertexInit() {
        
        let vertex = Vertex(.init(1.0, 2.0, 3.0),
                            .init(1.0, 0.0, 0.0, 1.0))
        
        #expect(vertex.position == SIMD3<Float>(1.0, 2.0, 3.0))
        
        #expect(vertex.color == SIMD4<Float>(1.0, 0.0, 0.0, 1.0))
    }
    
    // MARK: Codable
    
    @Test
    func vertexCodableRoundTrip() throws {
        
        let vertex = Vertex(.init(1.0, 2.0, 3.0),
                            .init(1.0, 0.0, 0.0, 1.0))
        
        let data = try JSONEncoder().encode(vertex)
        
        let decoded = try JSONDecoder().decode(Vertex.self,
                                               from: data)
        
        #expect(decoded.position == vertex.position)
        
        #expect(decoded.color == vertex.color)
    }
}
