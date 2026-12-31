// Aula 8: While, quantas cadeiras cabem ate mil reais
User Function CabeMil()
    Local nCadeiras := 0
    Local nTotal    := 0

    While nTotal + 300 <= 1000
        nTotal    := nTotal + 300
        nCadeiras := nCadeiras + 1
        ConOut("Cadeiras " + cValToChar(nCadeiras) + ": total " + cValToChar(nTotal))
    EndDo

    ConOut("Cabem " + cValToChar(nCadeiras) + " cadeiras, total " + cValToChar(nTotal))
Return
