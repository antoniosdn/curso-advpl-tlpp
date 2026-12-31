// Aula 9: a funcao recebe uma copia do valor
User Function MudaQtd(nQtd)
    nQtd := nQtd + 5
Return nQtd

User Function UsaCopia()
    Local nQtd  := 10
    Local nNova := 0

    nNova := U_MudaQtd(nQtd)

    ConOut("Quantidade: " + cValToChar(nQtd))
    ConOut("Nova: " + cValToChar(nNova))
Return
