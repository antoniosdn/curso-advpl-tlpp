// Aula 1, cena 6: trecho exibido no video
User Function SomaItem(nQtd, nPreco)
    Local nTotal := nQtd * nPreco
Return nTotal

// Teste: registra o resultado no console do AppServer
User Function ZTAULA01()
    ConOut("AULA01 PRW SomaItem(3, 12.50) = " + cValToChar(U_SomaItem(3, 12.50)))
Return
