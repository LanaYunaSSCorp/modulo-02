// Exibe substring a partir dos dados

DEF VAR cTexto AS CHAR NO-UNDO.
DEF VAR iPosInicial AS INT NO-UNDO.
DEF VAR iQuantCaract AS INT NO-UNDO.

UPDATE cTexto.
UPDATE iPosInicial.
UPDATE iQuantCaract.

DISPLAY SUBSTRING(cTexto, iPosInicial, iQuantCaract).
