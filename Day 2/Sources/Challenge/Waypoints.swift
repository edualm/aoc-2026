//
//  Waypoints.swift
//  Challenge
//

import Foundation

struct Waypoints {
    
    private static let startingAtR: [Character] = ["r", "o", "y", "g", "b", "v"]
    
    static func distance(from: Character, to: Character) -> Int {
        var startingAtX = startingAtR
        
        while startingAtX[0] != from {
            startingAtX.shiftRight()
        }
        
        let idx = startingAtX.firstIndex(of: to)!
        
        return idx == 0 ? 6 : idx
    }
}
