DEF VAR iNum AS INT NO-UNDO.
DEF VAR iCont AS INT NO-UNDO.
DEF VAR dNotaSemImposto AS DEC NO-UNDO.
DEF VAR dNotaComImposto AS DEC NO-UNDO.
DEF VAR cMsgNota AS CHAR NO-UNDO.

DEF VAR dValor AS DEC NO-UNDO.
DEF VAR iIcms AS INT NO-UNDO.
DEF VAR iPis AS INT NO-UNDO.
DEF VAR dValorImposto AS DEC NO-UNDO.

UPDATE iNum.

ASSIGN
    dNotaSemImposto = 0
    dNotaComImposto = 0
    .

FUNCTION fnExibirProdutos RETURNS LOG
    (INPUT pNum AS INT)
    :
    
    ASSIGN 
        dValor = 0
        iIcms = 0
        
        iPis = 0
        dValorImposto = 0
        .
    
    
    DO iCont = 1 TO pNum:

        UPDATE dValor.
        UPDATE iIcms.
        UPDATE iPis.
        
        ASSIGN dNotaSemImposto = dNotaSemImposto + dValor.
        
        ASSIGN dValorImposto = dValor + (dValor * (iIcms / 100)) + (dValor * (iPis / 100)). 
        
        ASSIGN dNotaComImposto = dNotaComImposto + dValorImposto.       
    
    END.
    
    RETURN YES.
    
END FUNCTION.
    
    
PROCEDURE pi-exibe-notas:
    DEF INPUT PARAM pNotaSemImposto AS DEC NO-UNDO.
    DEF INPUT PARAM pNotaComImposto AS DEC NO-UNDO.
    DEF INPUT PARAM pMsgNota AS CHAR NO-UNDO.
    
    MESSAGE SUBSTITUTE("Valor da nota sem imposto: &1, Valor da nota com imposto: &2", pNotaSemImposto, pNotaComImposto) 
        VIEW-AS ALERT-BOX INFORMATION BUTTONS OK.
        
END PROCEDURE.

IF fnExibirProdutos(iNum) THEN DO:

    RUN pi-exibe-notas(
        INPUT dNotaSemImposto,
        INPUT dNotaComImposto,
        INPUT cMsgNota
        ).
END.


