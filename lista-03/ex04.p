DEF VAR cLetras AS CHAR NO-UNDO.
DEF VAR cAlfabeto AS CHAR NO-UNDO.
DEF VAR iPos AS INT NO-UNDO.
DEF VAR cElem AS CHAR NO-UNDO.
DEF VAR iPosAlfabeto AS INT NO-UNDO.

UPDATE cLetras.

ASSIGN
    cAlfabeto = "A,B,C,D,E,F,G,H,I,J,K,L,M,N,O,P,Q,R,S,T,U,V,W,X,Y,Z".
    
DO iPos = 1 TO NUM-ENTRIES(cLetras, ","):

    ASSIGN cElem = ENTRY(iPos, cLetras, ","). // retorna o item referente a posicao marcada pelo delimitador
    
    ASSIGN iPosAlfabeto = LOOKUP(cElem, cAlfabeto, ","). // Retorna posicao DO ITEM
    
    IF iPosAlfabeto MOD 2 = 0 THEN DO:
        MESSAGE SUBSTITUTE("Caractere &1 est  na posi‡Æo par", cElem).
    END.
    
    ELSE DO:
       MESSAGE SUBSTITUTE("Caractere &1 est  na posi‡Æo ¡mpar", cElem). 
    END.
    
END. 


