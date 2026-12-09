DEF VAR cNome AS CHAR NO-UNDO.
DEF VAR cAlfabeto AS CHAR EXTENT 26 NO-UNDO.
DEF VAR iCont AS INT NO-UNDO.
DEF VAR cNomeArray AS CHAR EXTENT NO-UNDO.
DEF VAR iPos AS INT NO-UNDO.

UPDATE cNome.

ASSIGN 
    cAlfabeto[1] = "A"
    cAlfabeto[2] = "B"
    cAlfabeto[3] = "C"
    cAlfabeto[4] = "D"
    cAlfabeto[5] = "E"
    cAlfabeto[6] = "F"
    cAlfabeto[7] = "G"
    cAlfabeto[8] = "H"
    cAlfabeto[9] = "I"
    cAlfabeto[10] = "J"
    cAlfabeto[11] = "K"
    cAlfabeto[12] = "L"
    cAlfabeto[13] = "M"
    cAlfabeto[14] = "N"
    cAlfabeto[15] = "O"
    cAlfabeto[16] = "P"
    cAlfabeto[17] = "Q"
    cAlfabeto[18] = "R"
    cAlfabeto[19] = "S"
    cAlfabeto[20] = "T"
    cAlfabeto[21] = "U"
    cAlfabeto[22] = "V"
    cAlfabeto[23] = "W"
    cAlfabeto[24] = "X"
    cAlfabeto[25] = "Y"
    cAlfabeto[26] = "Z"
    .
   

DO iCont = 1 TO LENGTH(cNome):
    
    EXTENT(cNomeArray) = iCont.
    
    ASSIGN cNomeArray = cNomeArray + SUBSTRING(cNome, iCont, 1).
    
    ASSIGN iPos = LOOKUP(cNomeArray[iCont], cAlfabeto, "").
    
    MESSAGE iPos. 

END. 


