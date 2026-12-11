DEF VAR cPalavraSecreta AS CHAR NO-UNDO.
DEF VAR cLetra AS CHAR NO-UNDO.
DEF VAR cPalavraRevelada AS CHAR NO-UNDO.
DEF VAR cTentativas AS CHAR NO-UNDO.
DEF VAR iCont AS INT NO-UNDO.
DEF VAR iPosicao AS INT NO-UNDO.
DEF VAR iReveladas AS INT NO-UNDO.
DEF VAR iContAcertos AS INT NO-UNDO.

UPDATE cPalavraSecreta BLANK WITH FRAME fPalavraSecreta SIDE-LABELS.

ASSIGN 
    cPalavraSecreta = CAPS(cPalavraSecreta)
    cPalavraRevelada =  cPalavraSecreta
    .

DO iCont = 1 TO 5
    :
    UPDATE cLetra WITH FRAME fLetra SIDE-LABELS.
    
    IF LOOKUP(cLetra, cTentativas, ",") > 0 THEN NEXT. // Se for letra repetida, nao contar acertos
    
    ASSIGN cTentativas = SUBSTITUTE("&1,&2", cTentativas, cLetra). // Concatenacao
    
    IF INDEX(cPalavraSecreta, cLetra) = 0 THEN NEXT.
    
    ASSIGN iContAcertos = iContAcertos + 1.
    
    DO iPosicao = 1 TO LENGTH(cPalavraSecreta)
        :
        IF SUBSTRING(cPalavraSecreta, iPosicao, 1) = cLetra THEN DO:
            OVERLAY(cPalavraSecreta, iPosicao, 1) = "X".
            ASSIGN iReveladas = iReveladas + 1.
        END.
    END.
    
    
    
END.

IF iReveladas = LENGTH(cPalavraSecreta) THEN DO:

    MESSAGE SUBSTITUTE("Vocà acertou todas as letras! Total: &1", iContAcertos) SKIP
            SUBSTITUTE("Palavra: &1", cPalavraRevelada) SKIP
            SUBSTITUTE("Letras adivinhadas (marcadas com X): &1", cPalavraSecreta) SKIP 
            SUBSTITUTE("Letras enviadas: &1", cTentativas)
        VIEW-AS ALERT-BOX INFORMATION BUTTONS OK.
    
END.
ELSE DO:

    MESSAGE SUBSTITUTE("Palavra n∆o desevendada. Total de acertos: &1", iContAcertos) SKIP
            SUBSTITUTE("Palavra: &1", cPalavraRevelada) SKIP
            SUBSTITUTE("Letras adivinhadas (marcadas com X): &1", cPalavraSecreta) SKIP
            SUBSTITUTE("Letras enviadas: &1", cTentativas)
        VIEW-AS ALERT-BOX INFORMATION BUTTONS OK.
        
END.
 
