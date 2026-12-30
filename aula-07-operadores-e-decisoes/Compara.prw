// Aula 7: cada comparacao responde .T. ou .F.
User Function Compara()
    Local nTotal := 1000

    ConOut("Maior que mil: " + cValToChar(nTotal > 1000))
    ConOut("Maior ou igual a mil: " + cValToChar(nTotal >= 1000))
    ConOut("Menor que mil: " + cValToChar(nTotal < 1000))
    ConOut("Menor ou igual a mil: " + cValToChar(nTotal <= 1000))
    ConOut("Igual a mil: " + cValToChar(nTotal == 1000))
    ConOut("Diferente de mil: " + cValToChar(nTotal != 1000))

    ConOut("Texto com um igual: " + cValToChar("10" = "1"))
    ConOut("Texto com dois iguais: " + cValToChar("10" == "1"))
Return
