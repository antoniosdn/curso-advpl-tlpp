// Aula 7: Do Case, um caminho entre varios
User Function SitPed()
    Local cSituac := "2"
    Local cTexto  := ""

    Do Case
        Case cSituac == "1"
            cTexto := "Pendente"
        Case cSituac == "2"
            cTexto := "Aprovado"
        Case cSituac == "3"
            cTexto := "Rejeitado"
        Otherwise
            cTexto := "Desconhecida"
    EndCase

    ConOut("Situacao: " + cTexto)
Return
