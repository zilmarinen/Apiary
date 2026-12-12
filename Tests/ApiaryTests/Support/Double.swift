//
//  Double.swift
//
//  Created by Zack Brown on 12/12/2026.
//

internal extension Double {
    
    func isEqual(to other: Double,
                 withPrecision p: Double) -> Bool {
        
        self == other ||
            abs(self - other) < p
    }
}
