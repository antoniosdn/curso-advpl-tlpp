// Aula 8: For, um laco com contador
User Function SomaTres()
    Local nItem  := 0
    Local nTotal := 0

    For nItem := 1 To 3
        nTotal := nTotal + 25
        ConOut("Item " + cValToChar(nItem) + ": total " + cValToChar(nTotal))
    Next nItem

    ConOut("Contador na saida: " + cValToChar(nItem))
    ConOut("Total: " + cValToChar(nTotal))
Return
