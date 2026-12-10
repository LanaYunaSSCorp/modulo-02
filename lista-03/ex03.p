DEF VAR cNums AS CHAR NO-UNDO.
DEF VAR cAlfabeto AS CHAR NO-UNDO.
DEF VAR cElem AS CHAR NO-UNDO.
DEF VAR cTexto AS CHAR EXTENT NO-UNDO.

DEF VAR iPos AS INT NO-UNDO.
DEF VAR iQuantEl AS INT NO-UNDO.
DEF VAR iCont AS INT NO-UNDO.

ASSIGN
    cAlfabeto = "A,B,C,D,E,F,G,H,I,J,K,L,M,N,O,P,Q,R,S,T,U,V,W,X,Y,Z"
    iPos = 1
    .
    
UPDATE cNums.
    
ASSIGN iQuantEl = NUM-ENTRIES(cNums, ","). // retorna quantidade de elementos

DO iCont = 1 TO iQuantEl:
    ASSIGN cElem = ENTRY(iPos, cNums, ",").
    ASSIGN iPos = iPos + LENGTH(cElem).
    EXTENT(cTexto) = iCont.
    cTexto[iCont] = ENTRY(integer(cElem), cAlfabeto, ",").
    
    MESSAGE cTexto[iCont].
END. 



