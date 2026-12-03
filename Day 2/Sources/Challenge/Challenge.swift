//
//  Challenge.swift
//  Challenge
//

import Foundation
import Utilities

public struct Challenge: RunnableChallenge {
    
    public let day: Int = 2
    
    let input: [[String]]
    
    public init(input: [[String]]) {
        self.input = input
    }

    public func part1() -> String? {
        var inputAsCharacters = Array(input.reduce([], +)[0])
        
        var current: Character = "r"
        
        var distance = 0
        
        while inputAsCharacters.count > 0 {
            distance += Waypoints.distance(from: current, to: inputAsCharacters.first!)
            
            current = inputAsCharacters.first!
            
            inputAsCharacters.removeFirst()
        }
        
        return "\(distance)"
    }

    public func part2() -> String? {
        var inputAsCharacters = Array(input.reduce([], +)[0])
        
        var current: Character = "r"
        
        var distance = 0
        
        while inputAsCharacters.count > 0 {
            let unique = Set(inputAsCharacters)
            
            var biggest: (Int, Character?) = (0, nil)
            
            unique.forEach {
                let x = Waypoints.distance(from: current, to: $0)
                
                if x > biggest.0 {
                    biggest.0 = x
                    biggest.1 = $0
                }
            }
            
            distance += biggest.0
            current = biggest.1!
            
            inputAsCharacters.remove(at: inputAsCharacters.firstIndex(of: current)!)
        }
        
        return "\(distance)"
    }
}
