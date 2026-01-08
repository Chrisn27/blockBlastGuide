import Foundation

struct Piece {
    let shape: [[Bool]]
    let color: String
    
    // Some basic piece shapes
    static let pieces: [Piece] = [
        // Single block
        Piece(shape: [[true]], color: "red"),
        
        // 2x1 horizontal
        Piece(shape: [[true, true]], color: "green"),
        
        // 2x2 square
        Piece(shape: [
            [true, true],
            [true, true]
        ], color: "blue"),
        
        // L-shape
        Piece(shape: [
            [true, false],
            [true, false],
            [true, true]
        ], color: "orange"),
        
        // 3x1 horizontal line
        Piece(shape: [[true, true, true]], color: "purple")
    ]
}
