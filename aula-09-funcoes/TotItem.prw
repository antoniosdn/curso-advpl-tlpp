// Aula 9: uma funcao que recebe valores e devolve um resultado
User Function TotItem(nQtd, nPreco)
    Local nTotal := 0

    nTotal := nQtd * nPreco
Return nTotal

User Function UsaItem()
    Local nCaneta := 0
    Local nPapel  := 0

    nCaneta := U_TotItem(10, 2.50)
    nPapel  := U_TotItem(2, 300)

    ConOut("Canetas: " + cValToChar(nCaneta))
    ConOut("Papel: " + cValToChar(nPapel))
Return
