// Aula 6: Static guarda o valor entre uma chamada e outra
User Function ContaVez()
    Static nVezes := 0
    nVezes := nVezes + 1
    ConOut("Vezes: " + cValToChar(nVezes))
Return

User Function TresVez()
    U_ContaVez()
    U_ContaVez()
    U_ContaVez()
Return
