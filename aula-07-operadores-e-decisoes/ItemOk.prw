// Aula 7: juntar condicoes com .And., .Or. e .Not.
User Function ItemOk()
    Local nQtd      := 10
    Local nPreco    := 2.50
    Local cSituac   := "1"
    Local lAprovado := .F.

    If nQtd > 0 .And. nPreco > 0
        ConOut("O item esta completo")
    EndIf

    If cSituac == "1" .Or. cSituac == "3"
        ConOut("O pedido pode ser alterado")
    EndIf

    If .Not. lAprovado
        ConOut("O pedido ainda nao foi aprovado")
    EndIf
Return
