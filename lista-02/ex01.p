DEF VAR iQtdKm AS INT NO-UNDO.
DEF VAR iTempo AS INT NO-UNDO.
DEF VAR iLitros AS INT NO-UNDO.
DEF VAR cMsg AS CHAR NO-UNDO.

DEF VAR dVelocMedia AS DEC NO-UNDO.
DEF VAR dMedConsumo AS DEC NO-UNDO.
DEF VAR dTaxa AS DEC NO-UNDO.

UPDATE iQtdKm.
UPDATE iTempo.
UPDATE iLitros.

PROCEDURE pi-exibe-taxa:
    DEF INPUT PARAM pQtdKm AS INT NO-UNDO.
    DEF INPUT PARAM pTempo AS INT NO-UNDO.
    DEF INPUT PARAM pLitros AS INT NO-UNDO.
    DEF INPUT PARAM pMsg AS CHAR NO-UNDO.
    
    ASSIGN dVelocMedia = pQtdKm / pTempo.
    ASSIGN dMedConsumo =  pQtdKm / pLitros.

    IF dVelocMedia > 80 AND dMedConsumo > 8 THEN DO:
        ASSIGN dTaxa = 0.5 * pQtdKm.   
    END.
    
    ELSE DO:
        ASSIGN dTaxa = 0.25 * pQtdKm. 
    END.
    
    MESSAGE SUBSTITUTE("Velocidade m‚dia: &1, m‚dia de consumo: &2 e taxa: &3", dVeloCMedia, dMedConsumo, dTaxa).

END PROCEDURE.

RUN pi-exibe-taxa(
    INPUT iQtdKm,
    INPUT iTempo,
    INPUT iLitros,
    INPUT cMsg
    ). 
