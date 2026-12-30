// Aula 5: dados do cabecalho do pedido, em ADVPL
User Function PedCab()
    Local cSolic    := "Ana"
    Local nTotal    := 850.50
    Local dEntrega  := SToD("20270115")
    Local lAprovado := .T.

    nTotal := nTotal + 100

    ConOut("Solicitante: " + cSolic)
    ConOut("Total: " + cValToChar(nTotal))
    ConOut("Entrega: " + DToC(dEntrega))
    ConOut("Aprovado: " + cValToChar(lAprovado))
Return
