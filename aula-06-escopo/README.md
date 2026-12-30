# Aula 6: Escopo

Quem enxerga uma variável e até quando ela existe.

| Palavra | Quem enxerga | Até quando existe |
|---|---|---|
| `Local` | só a função que declarou | até a função terminar |
| `Private` | a função que declarou e as que ela chamar | até a função que declarou terminar |
| `Static` | não sai do arquivo em que foi criada | guarda o valor entre uma chamada e outra, enquanto o programa roda |
| `Public` | todas as funções daquela execução | continua depois que a função que criou termina |

Comece sempre por `Local`. Precisa guardar um valor entre uma chamada e outra? `Static`. `Private` e `Public` aparecem em código antigo e em rotinas do próprio Protheus: aprenda a ler, mas não comece por elas.

## Resposta do exercício 5

[ItemDoPedido.tlpp](ItemDoPedido.tlpp) declara uma variável para cada campo do item do pedido. É uma resposta de exemplo: se a sua usa outros nomes, ou está em ADVPL, sem o tipo no fim, também pode estar certa.

- Número do pedido, item e produto são textos, entre aspas. O item tem zeros à esquerda e não entra em conta.
- Quantidade e preço unitário são números, sem aspas, com ponto na casa decimal.

## O código da aula

| Fonte | Linguagem | O que observar |
|---|---|---|
| [TotErro.prw](TotErro.prw) | ADVPL | o erro do começo: a função do frete troca o total do pedido |
| [TotCerto.prw](TotCerto.prw) | ADVPL | a correção: cada função com a própria variável |
| [ContaVez.prw](ContaVez.prw) | ADVPL | `Static` guarda o valor entre as chamadas |
| [TotalDoPedido.tlpp](TotalDoPedido.tlpp) | TLPP | o código corrigido, com nomes longos e o tipo escrito com `as` |

As linhas com `ConOut` não aparecem no vídeo: elas só mostram o resultado no console. A função `TresVez`, em `ContaVez.prw`, chama o contador três vezes.

## Para executar

Se você já tem um ambiente de teste, compile os fontes e execute cada função. O resultado aparece no console do AppServer:

| Execute | Resultado |
|---|---|
| `U_TotErro` | `Frete: 35` e `Total do pedido: 35` |
| `U_TotCerto` | `Frete: 35` e `Total do pedido: 850` |
| `U_TresVez` | `Vezes: 1`, `Vezes: 2` e `Vezes: 3` |
| `U_TotalDoPedido` | `Frete: 35` e `Total do pedido: 850` |

Se você ainda não tem o ambiente, só leia o código. Vamos preparar tudo no módulo 3.

## Erros comuns

| Situação | O que acontece |
|---|---|
| Ler uma variável que aquela função não enxerga | o programa para: `variable does not exist` |
| Guardar um valor em um nome que não foi declarado e não existe | não dá erro: o programa cria a variável, como `Private` |
| Escrever `Local` depois de um comando da função | não compila: `LOCAL declaration follows executable statement` |

Declare sempre, no começo da função.

## Exercício

O fonte [ResumoDoPedido.tlpp](ResumoDoPedido.tlpp) guarda a quantidade de canetas do pedido, 10, e chama outra função, que guarda quantas linhas o pedido tem, 3. Responda:

1. No fim da primeira função, quanto vale a quantidade?
2. Qual linha causou o problema?
3. Como ficam as declarações corrigidas?

Escreva o código certo e guarde junto com os outros: ele vai rodar na aula 16. A correção abre a aula 7.
