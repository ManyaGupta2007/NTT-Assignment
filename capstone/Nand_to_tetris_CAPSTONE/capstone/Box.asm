// Name: Manya Gupta; Roll number: 2501730092; K=92
// K mod 4 = 0 -> width = 16 x 1 = 16 pixels (1 word).
// Box: starts at row 92, height 20 rows, width 16 pixels (1 word).
// While any key is pressed, paint black; otherwise clear the same area.

(LOOP)
    @KBD
    D=M
    @DRAW
    D;JGT

// Clear the box: 20 rows x 1 word.
    @SCREEN
    D=A
    @2944
    D=D+A
    @PTR
    M=D
    @20
    D=A
    @ROWS
    M=D
(CLEAR_ROW)
    @1
    D=A
    @COLS
    M=D
(CLEAR_COL)
    @PTR
    A=M
    M=0
    @PTR
    M=M+1
    @COLS
    MD=M-1
    @CLEAR_COL
    D;JGT
    @31
    D=A
    @PTR
    M=D+M
    @ROWS
    MD=M-1
    @CLEAR_ROW
    D;JGT
    @LOOP
    0;JMP

(DRAW)
// Draw the box: 20 rows x 1 word, each word = 16 black pixels.
    @SCREEN
    D=A
    @2944
    D=D+A
    @PTR
    M=D
    @20
    D=A
    @ROWS
    M=D
(DRAW_ROW)
    @1
    D=A
    @COLS
    M=D
(DRAW_COL)
    @PTR
    A=M
    M=-1
    @PTR
    M=M+1
    @COLS
    MD=M-1
    @DRAW_COL
    D;JGT
    @31
    D=A
    @PTR
    M=D+M
    @ROWS
    MD=M-1
    @DRAW_ROW
    D;JGT
    @LOOP
    0;JMP
