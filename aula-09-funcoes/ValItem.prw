// Aula 9: uma funcao que usa outra, do mesmo arquivo
User Function ValItem(nQtd, nPreco)
    Local nValor := 0

    If QtdOk(nQtd)
        nValor := nQtd * nPreco
    EndIf
Return nValor

Static Function QtdOk(nQtd)
Return nQtd > 0

User Function UsaVal()
    ConOut("Dez canetas: " + cValToChar(U_ValItem(10, 2.50)))
    ConOut("Quantidade zero: " + cValToChar(U_ValItem(0, 2.50)))
    ConOut("Quantidade -3: " + cValToChar(U_ValItem(-3, 2.50)))
Return
