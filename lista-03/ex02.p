DEF VAR cNome AS CHAR NO-UNDO.
DEF VAR cAlfabeto AS CHAR NO-UNDO.
DEF VAR iCont AS INT NO-UNDO.
DEF VAR cNomeCaractere AS CHAR NO-UNDO.
DEF VAR iPos AS INT NO-UNDO.

ASSIGN 
    cAlfabeto = "A,B,C,D,E,F,G,H,I,J,K,L,M,N,O,P,Q,R,S,T,U,V,W,X,Y,Z". 
    
UPDATE cNome.

DO iCont = 1 TO LENGTH(cNome):
    
    ASSIGN cNomeCaractere = SUBSTRING(cNome, iCont, 1).
     
    ASSIGN iPos = LOOKUP(cNomeCaractere, cAlfabeto, ",").
    
    MESSAGE iPos. 

END. 


