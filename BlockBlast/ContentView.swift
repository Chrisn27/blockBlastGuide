import SwiftUI

struct ContentView: View {
    @State private var grid: [[String?]] = Array(repeating: Array(repeating: nil, count: 8), count: 8)
    @State private var selectedPiece: Piece? = nil
    @State private var availablePieces = [Piece.pieces[0], Piece.pieces[2], Piece.pieces[4]]
    @State private var score: Int = 0
    
    var body: some View {
        VStack(spacing: 0) {
            Text("Block Puzzle Guide")
                .font(.title)
                .padding()

            Text("Score: \(score)")
                .font(.headline)
                .padding(.bottom)
            
            VStack(spacing: 2) {
                ForEach(0..<8) { row in
                    HStack(spacing: 2) {
                        ForEach(0..<8) { col in
                            Rectangle()
                                .fill(grid[row][col] != nil ? colorFromString(grid[row][col]!) : Color.gray.opacity(0.3))
                                .frame(width: 40, height: 40)
                                .border(Color.black, width: 1)
                                .onTapGesture {
                                    placePiece(at: row, col: col)
                                }
                        }
                    }
                }
            }
            .padding()
            
            Text("Available Pieces")
                .font(.headline)
                .padding(.top)

            HStack(spacing: 20) {
                ForEach(0..<availablePieces.count, id: \.self) { index in
                    PieceView(piece: availablePieces[index], isSelected: selectedPiece?.color == availablePieces[index].color)
                        .onTapGesture {
                            selectedPiece = availablePieces[index]
                        }
                }
            }
            .padding()
            
            Spacer()
        }
    }
    
    func placePiece(at row: Int, col: Int) {
        guard let piece = selectedPiece else { return }
        
        if canPlacePiece(piece, at: row, col: col) {
            for r in 0..<piece.shape.count {
                for c in 0..<piece.shape[r].count {
                    if piece.shape[r][c] {
                        grid[row + r][col + c] = piece.color
                    }
                }
            }
            
            var blocksPlaced = 0
            for r in 0..<piece.shape.count {
                for c in 0..<piece.shape[r].count {
                    if piece.shape[r][c] {
                        blocksPlaced += 1
                    }
                }
            }
            score += blocksPlaced
            
            clearCompletedLines()
            
            selectedPiece = nil
        }
    }
        
    func canPlacePiece(_ piece: Piece, at row: Int, col: Int) -> Bool {
        if row + piece.shape.count > 8 { return false }
        
        for r in 0..<piece.shape.count {
            if col + piece.shape[r].count > 8 { return false }
            
            for c in 0..<piece.shape[r].count {
                if piece.shape[r][c] {
                    if grid[row + r][col + c] != nil {
                        return false
                    }
                }
            }
        }
        return true
    }
    
    func clearCompletedLines() {
        var rowsToClear: [Int] = []
        var colsToClear: [Int] = []
        
        // Check rows
        for row in 0..<8 {
            if grid[row].allSatisfy({ $0 != nil }) {
                rowsToClear.append(row)
            }
        }
        
        for col in 0..<8 {
            var columnFilled = true
            for row in 0..<8 {
                if grid[row][col] == nil {
                    columnFilled = false
                    break
                }
            }
            if columnFilled {
                colsToClear.append(col)
            }
        }
        
        let linesCleared = rowsToClear.count + colsToClear.count
        if linesCleared > 0 {
            score += linesCleared * 10
            // Bonus for combos
            if linesCleared > 1 {
                score += (linesCleared - 1) * 10
            }
        }
        
        for row in rowsToClear {
            for col in 0..<8 {
                grid[row][col] = nil
            }
        }
        
        for col in colsToClear {
            for row in 0..<8 {
                grid[row][col] = nil
            }
        }
    }
    
    func colorFromString(_ colorName: String) -> Color {
        switch colorName {
        case "red": return .red
        case "green": return .green
        case "blue": return .blue
        case "orange": return .orange
        case "purple": return .purple
        default: return .gray
        }
    }
}

struct PieceView: View {
    let piece: Piece
    let isSelected: Bool
    
    var body: some View {
        VStack(spacing: 2) {
            ForEach(0..<piece.shape.count, id: \.self) { row in
                HStack(spacing: 2) {
                    ForEach(0..<piece.shape[row].count, id: \.self) { col in
                        if piece.shape[row][col] {
                            Rectangle()
                                .fill(colorFromString(piece.color))
                                .frame(width: 25, height: 25)
                                .border(Color.black, width: 1)
                        } else {
                            Rectangle()
                                .fill(Color.clear)
                                .frame(width: 25, height: 25)
                        }
                    }
                }
            }
        }
        .padding(8)
        .background(isSelected ? Color.yellow.opacity(0.3) : Color.clear)
        .cornerRadius(8)
    }
    
    func colorFromString(_ colorName: String) -> Color {
        switch colorName {
        case "red": return .red
        case "green": return .green
        case "blue": return .blue
        case "orange": return .orange
        case "purple": return .purple
        default: return .gray
        }
    }
}
