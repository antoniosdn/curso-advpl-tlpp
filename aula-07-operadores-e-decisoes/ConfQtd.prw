// Aula 7: If e Else, dois caminhos
User Function ConfQtd()
    Local nQtd   := 10
    Local cAviso := ""

    If nQtd > 0
        cAviso := "Quantidade certa"
    Else
        cAviso := "Informe a quantidade"
    EndIf

    ConOut(cAviso)
Return
