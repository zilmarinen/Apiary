//
//  BoundingVolumeComponent.swift
//  Apiary
//
//  Created by Zack Brown on 09/12/2026.
//

import Deltille

public struct BoundingVolumeComponent<T: Tile>: @MainActor Component {
    
    public static var componentID: String { "\(T.self)".lowercased() + "_bounds" }
    
    public let tile: T
    public let scale: Scale
    
    public init(_ tile: T,
                _ scale: Scale) {
        
        self.tile = tile
        self.scale = scale
    }
}
