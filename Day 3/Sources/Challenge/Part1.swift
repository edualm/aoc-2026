//
//  Part1.swift
//  Day 3
//
//  Created by Eduardo Almeida on 03/12/2026.
//

struct Part1 {
    
    static func checkForSquareWithRotation(in map: [[Character]], startX: Int, startY: Int, size: Int, rot: Int) -> Bool {
        guard startX + size < map.count && startY + size < map.count else {
            return false
        }
        
        return map[startY][startX + rot] == "#"
            && map[startY + rot][startX + size] == "#"
            && map[startY + size][startX - rot] == "#"
            && map[startY + size - rot][startX + size] == "#"
    }
    
    static func checkForSquare(in map: [[Character]], startX: Int, startY: Int, size: Int) -> Bool {
        guard startX + size < map.count && startY + size < map.count else {
            return false
        }
        
        return map[startY][startX] == "#"
            && map[startY][startX + size] == "#"
            && map[startY + size][startX] == "#"
            && map[startY + size][startX + size] == "#"
    }
    
    static func checkForSquares(in map: [[Character]], startX: Int, startY: Int) -> Int {
        var sq = 0
        
        guard map.count - startY >= 1 else {
            return 0
        }
        
        for i in 1...(map.count - startY) {
            sq += checkForSquare(in: map, startX: startX, startY: startY, size: i) ? 1 : 0
        }
        
        return sq
    }
    
    static func checkForSquares(in map: [[Character]]) -> Int {
        var sq = 0
        
        for i in 0...(map.count) {
            for j in 0...(map.count) {
                sq += checkForSquares(in: map, startX: j, startY: i)
            }
        }
        
        return sq
    }
    
    static func run(_ map: [[Character]]) -> String? {
        return "\(checkForSquares(in: map))"
    }
}
