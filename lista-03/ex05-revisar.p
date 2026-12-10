DEF VAR cPalavraSecreta AS CHAR NO-UNDO.
DEF VAR cLetras AS CHAR EXTENT 15 NO-UNDO.
DEF VAR iContAcertos AS INT NO-UNDO.
DEF VAR iCont AS INT NO-UNDO.
DEF VAR iContPalavra AS INT NO-UNDO.
DEF VAR cArrayPalavraSecreta AS CHAR EXTENT NO-UNDO.

ASSIGN iContAcertos = 0.

UPDATE cPalavraSecreta.

DO iCont = 1 TO EXTENT(cLetras):
    UPDATE cLetras[iCont].
    
    DO iContPalavra = 1 TO LENGTH(cPalavraSecreta):
    
        EXTENT(cArrayPalavraSecreta) = iContPalavra.
        
        ASSIGN cArrayPalavraSecreta[iContPalavra] = SUBSTRING(cPalavraSecreta, iContPalavra, 1). 
    
        IF LOOKUP(cLetras[iContPalavra], cArrayPalavraSecreta, "") > 0 THEN DO:
            OVERLAY(cPalavraSecreta, iContPalavra, 1) = "X". // substitui na palavraSecreta, na posicao iCont, com quantidade = 1 o valor X
            ASSIGN iContAcertos = iContAcertos + 1.    
            MESSAGE cArrayPalavraSecreta[iContPalavra]. // Resultado da palavra com X se acertou.   
        END.    
    
    END.

END.

IF iContAcertos = LENGTH(cPalavraSecreta) THEN DO:

    MESSAGE SUBSTITUTE("Vocà acertou todas as letras! Total: &1", iContAcertos).
    
END.
ELSE DO:

    MESSAGE SUBSTITUTE("Vocà n∆o acertou todas as letras. Total: &1", iContAcertos).
    
END.
 
