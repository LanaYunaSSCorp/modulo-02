DEF VAR iHorario AS INT NO-UNDO.
DEF VAR dData AS DATE NO-UNDO.
DEF VAR lCliente AS LOG NO-UNDO.
DEF VAR lAgendado AS LOG NO-UNDO.

UPDATE iHorario.
UPDATE dData.
UPDATE lCliente.
UPDATE lAgendado.

FUNCTION fnExibirValor RETURNS DEC 
    (INPUT lCliente AS LOG,
    INPUT lAgendado AS LOG)
    :
    
    DEF VAR iValor AS INT NO-UNDO.
       
    IF lCliente AND lAgendado THEN DO:
        ASSIGN iValor = 20.        
    END.
    
    ELSE IF lCliente AND NOT lAgendado THEN DO:
        ASSIGN iValor = 22.        
    END.
    
    ELSE IF NOT lCliente AND lAgendado THEN DO:
        ASSIGN iValor = 23.        
    END.
    
    ELSE DO:
        ASSIGN iValor = 27.        
    END.
    
    RETURN iValor.
    
END FUNCTION.

MESSAGE lCliente.
MESSAGE lAgendado.
MESSAGE fnExibirValor(lCliente, lAgendado).
