DEF VAR iPeso AS INT NO-UNDO.
DEF VAR iDistancia AS INT NO-UNDO.
DEF VAR cUrgencia AS CHAR NO-UNDO.

DEF VAR dSomaPeso AS DEC NO-UNDO.
DEF VAR dSomaDist AS DEC NO-UNDO.
DEF VAR dSomaTot AS DEC NO-UNDO.

UPDATE iPeso.
UPDATE iDistancia.
UPDATE cUrgencia.

ASSIGN 
    dSomaPeso = 0
    dSomaDist = 0
    dSomaTot = 0
    .

PROCEDURE p-exibe-taxa:
    DEF INPUT PARAM pPeso AS INT NO-UNDO.
    DEF INPUT PARAM pDistancia AS INT NO-UNDO.
    DEF INPUT PARAM pUrgencia AS CHAR NO-UNDO.
    
    IF TRUNCATE(pPeso / 250, 0) > 0 THEN DO:
        DEF VAR iDiv1 AS INT NO-UNDO.
        ASSIGN iDiv1 = TRUNCATE(pPeso / 250, 0).
        ASSIGN dSomaPeso = 50 * iDiv1.
    END.                             
    
    IF TRUNCATE(pDistancia / 100, 0) > 0 THEN DO:
       DEF VAR iDiv2 AS INT NO-UNDO.
       ASSIGN iDiv2 = TRUNCATE(pPeso / 250, 0).
       
       IF pDistancia > 700 THEN DO:
           ASSIGN dSomaDist = 50 * iDiv2.      
       END.
       
       ELSE DO:
          ASSIGN dSomaDist = 30 * iDiv2.
       END.        
    END.
    
    ASSIGN dSomaTot = dSomaPeso + dSomaDist.
    
    IF pUrgencia = "B" THEN DO:
        ASSIGN dSomaTot = dSomaTot + (dSomaTot * (0.5 / 100)).    
    END.
    
    ELSE IF pUrgencia = "M" THEN DO:
        ASSIGN dSomaTot = dSomaTot + (dSomaTot * (2.5 / 100)). 
    END.
    
    ELSE IF pUrgencia = "A" THEN DO:
       ASSIGN dSomaTot = dSomaTot + (dSomaTot * (8 / 100)).  
    END.
    
    MESSAGE SUBSTITUTE("Taxa a ser paga: &1", dSomaTot).

END PROCEDURE.

RUN p-exibe-taxa(
    INPUT iPeso,
    INPUT iDistancia,
    INPUT cUrgencia
    ).
