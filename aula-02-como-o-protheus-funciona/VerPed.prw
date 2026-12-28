// Aula 2, cena 5: trecho exibido no video
User Function VerPed(cItem, nQtd, nValor)
    If !TemItem(cItem) .Or. nQtd <= 0
        Return "Recusado"
    EndIf
    If nValor > 1000
        Return "Precisa aprovar"
    EndIf
Return "Pode gravar"

// Auxiliar: diz se o material existe. Lista ficticia, sem banco de dados
Static Function TemItem(cItem)
    Local aItens := {"Caneta azul", "Caderno", "Grampeador"}
Return aScan(aItens, {|cNome| cNome == cItem}) > 0

// Teste: registra os resultados no console do AppServer
User Function ZTVERPED()
    ConOut("AULA02 item inexistente = " + U_VerPed("Lapis roxo", 10, 50))
    ConOut("AULA02 quantidade zero = " + U_VerPed("Caneta azul", 0, 50))
    ConOut("AULA02 valor 1000 = " + U_VerPed("Caneta azul", 10, 1000))
    ConOut("AULA02 valor 1000,01 = " + U_VerPed("Caneta azul", 10, 1000.01))
Return
