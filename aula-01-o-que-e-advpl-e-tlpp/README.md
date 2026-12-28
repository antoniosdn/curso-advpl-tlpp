# Aula 1: O que é ADVPL e TLPP

O mesmo cálculo escrito nas duas linguagens: quantidade vezes preço.

| Fonte | Linguagem | Função | O que observar |
|---|---|---|---|
| [SomaItem.prw](SomaItem.prw) | ADVPL | `SomaItem` | nome curto, por causa do limite de 10 caracteres |
| [CalculaTotalDoItem.tlpp](CalculaTotalDoItem.tlpp) | TLPP | `CalculaTotalDoItem` | nome longo e tipos declarados com `as Numeric` |

No ADVPL, o prefixo `U_` da `User Function` conta no limite. Sobram 8 caracteres para o nome, exatamente o tamanho de `SomaItem`.

## Para executar

Se você já tem um ambiente de teste, compile os dois fontes e execute `U_ZTAULA01` e `U_ZTAula01Tlpp`. O resultado aparece no console do AppServer:

```
AULA01 PRW SomaItem(3, 12.50) = 37.5
AULA01 TLPP CalculaTotalDoItem(3, 12.50) = 37.5
```

Testado no AppServer 24.3.1.11. Nomes longos em `.tlpp` exigem o AppServer 17.3.0.0 ou superior.

Se você ainda não tem o ambiente, só leia o código. Vamos preparar tudo no módulo 3.

## Exercício

Complete a frase, pensando no Pedido Interno de Materiais:

> O meu sistema vai ajudar **[quem]** a **[fazer o quê]**, para evitar **[qual problema]**.

Guarde a resposta: ela é o objetivo do seu projeto. A correção abre a aula 2.
