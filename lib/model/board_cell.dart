class BoardCell{
  final int boardPath;
 final int row;
 final int column;
 const BoardCell({
   required this.boardPath,
   required this.row,
   required this.column,
});

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is BoardCell &&
            boardPath == other.boardPath &&
            column == other.column &&
            row == other.row;
  }
  @override
  int get hashCode => Object.hash(boardPath, column, row);

  @override
  String toString() {
    return 'BoardCell(boardPath: $boardPath, column: $column, row: $row)';
  }
}