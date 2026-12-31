// Aula 8: o contador escolhe o valor de cada item
User Function SomaPed()
    Local nItem  := 0
    Local nValor := 0
    Local nTotal := 0

    For nItem := 1 To 3
        Do Case
            Case nItem == 1
                nValor := 10 * 2.50
            Case nItem == 2
                nValor := 5 * 20
            Case nItem == 3
                nValor := 2 * 300
        EndCase

        nTotal := nTotal + nValor
        ConOut("Item " + cValToChar(nItem) + ": valor " + cValToChar(nValor) + ", total " + cValToChar(nTotal))
    Next nItem

    ConOut("Total do pedido: " + cValToChar(nTotal))
Return
