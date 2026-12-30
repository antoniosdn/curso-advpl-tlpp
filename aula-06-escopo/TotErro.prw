// Aula 6: o total do pedido e trocado por outra funcao (com erro)
User Function TotErro()
    Private nTotal := 850

    U_FreErro()
    ConOut("Total do pedido: " + cValToChar(nTotal))
Return

User Function FreErro()
    nTotal := 35
    ConOut("Frete: " + cValToChar(nTotal))
Return
