INCLUDE Irvine32.inc

.data
board DWORD 5,3,0, 0,7,0, 0,0,0
      DWORD 6,0,0, 1,9,5, 0,0,0
      DWORD 0,9,8, 0,0,0, 0,6,0
      DWORD 8,0,0, 0,6,0, 0,0,3
      DWORD 4,0,0, 8,0,3, 0,0,1
      DWORD 7,0,0, 0,2,0, 0,0,6
      DWORD 0,6,0, 0,0,0, 2,8,0
      DWORD 0,0,0, 4,1,9, 0,0,5
      DWORD 0,0,0, 0,8,0, 0,7,9

msgPuzzle BYTE "SUDOKU PUZZLE:",0
msgRow BYTE "Enter row (1-9, 0 to quit): ",0
msgCol BYTE "Enter column (1-9): ",0
msgNum BYTE "Enter number (1-9): ",0
msgInvalid BYTE "Invalid move! Try again.",0
msgOccupied BYTE "This cell is already filled!",0
msgSolved BYTE "Congratulations! You solved Sudoku!",0
msgExit BYTE "Game ended.",0
space BYTE " ",0
boxLine BYTE "+-------+-------+-------+",0

rowNum DWORD ?
colNum DWORD ?
inputRow DWORD ?
inputCol DWORD ?
inputNum DWORD ?
cellIndex DWORD ?

.code
PrintBoard PROC
    push eax
    push ecx
    push edx
    push esi
    mov esi, OFFSET board
    mov rowNum, 0
    mov edx, OFFSET boxLine
    call WriteString
    call Crlf
RowPrint:
    mov al, '|'
    call WriteChar
    mov al, ' '
    call WriteChar
    mov ecx, 9
    mov colNum, 0
ColPrint:
    mov eax, [esi]
    call WriteDec
    mov al, ' '
    call WriteChar
    add esi, 4
    inc colNum
    cmp colNum, 3
    je VerticalLine
    cmp colNum, 6
    je VerticalLine
    jmp NextCol
VerticalLine:
    mov al, '|'
    call WriteChar
    mov al, ' '
    call WriteChar
NextCol:
    loop ColPrint
    mov al, '|'
    call WriteChar
    call Crlf
    inc rowNum
    cmp rowNum, 3
    je PrintSeparator
    cmp rowNum, 6
    je PrintSeparator
    cmp rowNum, 9
    je PrintSeparator
    jmp RowPrint
PrintSeparator:
    mov edx, OFFSET boxLine
    call WriteString
    call Crlf
    cmp rowNum, 9
    jne RowPrint
    pop esi
    pop edx
    pop ecx
    pop eax
    ret
PrintBoard ENDP

IsValid PROC
    push ecx
    push edx
    push edi
    mov eax, esi
    mov edx, 0
    mov ecx, 9
    div ecx
    mov rowNum, eax
    mov colNum, edx
    mov eax, rowNum
    mov ecx, 9
    mul ecx
    mov edi, eax
    mov ecx, 9
CheckRow:
    cmp board[edi*4], ebx
    je NotValid
    inc edi
    loop CheckRow
    mov edi, colNum
    mov ecx, 9
CheckCol:
    cmp board[edi*4], ebx
    je NotValid
    add edi, 9
    loop CheckCol
    mov eax, rowNum
    mov edx, 0
    mov ecx, 3
    div ecx
    mul ecx
    mov edi, 9
    mul edi
    mov edi, eax
    mov eax, colNum
    mov edx, 0
    mov ecx, 3
    div ecx
    mul ecx
    add edi, eax
    mov ecx, 3
CheckBox:
    cmp board[edi*4], ebx
    je NotValid
    cmp board[edi*4+4], ebx
    je NotValid
    cmp board[edi*4+8], ebx
    je NotValid
    add edi, 9
    loop CheckBox
    mov eax, 1
    jmp DoneValid
NotValid:
    mov eax, 0
DoneValid:
    pop edi
    pop edx
    pop ecx
    ret
IsValid ENDP

CheckComplete PROC
    push esi
    push ecx
    mov esi, 0
    mov ecx, 81
CheckCells:
    cmp board[esi*4], 0
    je NotComplete
    inc esi
    loop CheckCells
    mov eax, 1
    jmp CompleteDone
NotComplete:
    mov eax, 0
CompleteDone:
    pop ecx
    pop esi
    ret
CheckComplete ENDP

main PROC
    mov edx, OFFSET msgPuzzle
    call WriteString
    call Crlf
    call PrintBoard
UserLoop:
    call Crlf
    mov edx, OFFSET msgRow
    call WriteString
    call ReadDec
    cmp eax, 0
    je GameExit
    cmp eax, 9
    ja InvalidInput
    mov inputRow, eax
    mov edx, OFFSET msgCol
    call WriteString
    call ReadDec
    cmp eax, 1
    jb InvalidInput
    cmp eax, 9
    ja InvalidInput
    mov inputCol, eax
    mov edx, OFFSET msgNum
    call WriteString
    call ReadDec
    cmp eax, 1
    jb InvalidInput
    cmp eax, 9
    ja InvalidInput
    mov inputNum, eax
    mov eax, inputRow
    dec eax
    mov ebx, 9
    mul ebx
    mov ebx, inputCol
    dec ebx
    add eax, ebx
    mov cellIndex, eax
    mov esi, cellIndex
    cmp board[esi*4], 0
    jne Occupied
    mov ebx, inputNum
    call IsValid
    cmp eax, 1
    jne InvalidMove
    mov esi, cellIndex
    mov ebx, inputNum
    mov board[esi*4], ebx
    call Crlf
    call PrintBoard
    call CheckComplete
    cmp eax, 1
    je GameWon
    jmp UserLoop
InvalidInput:
    mov edx, OFFSET msgInvalid
    call WriteString
    call Crlf
    jmp UserLoop
Occupied:
    mov edx, OFFSET msgOccupied
    call WriteString
    call Crlf
    jmp UserLoop
InvalidMove:
    mov edx, OFFSET msgInvalid
    call WriteString
    call Crlf
    jmp UserLoop
GameWon:
    call Crlf
    mov edx, OFFSET msgSolved
    call WriteString
    call Crlf
    jmp Finish
GameExit:
    mov edx, OFFSET msgExit
    call WriteString
    call Crlf
Finish:
    exit
main ENDP
END main
