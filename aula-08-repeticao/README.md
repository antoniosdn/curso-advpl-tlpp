# Aula 8: Repetição

Como repetir um trabalho com `For` e com `While`, somar valores dentro do laço e garantir que ele termina.

| Comando | O que faz |
|---|---|
| `For ... To ... Next` | repete com um contador, que anda sozinho, de um em um |
| `While ... EndDo` | repete enquanto a resposta for verdadeira; a pergunta vem antes de cada volta |

Sabe quantas voltas são? Use o `For`. Depende de uma condição? Use o `While`.

A variável que vai juntando os valores é o acumulador. Ela começa em zero **antes** do laço: se o zero ficar lá dentro, a soma recomeça a cada volta.

## Resposta do exercício 7

[RegraDeAprovacao.tlpp](RegraDeAprovacao.tlpp) declara o valor total, que é um número, e a aprovação, que é um lógico, e decide com `If` e `Else`. Testando no papel: 850 não precisa, 1.000 também não, porque não está acima de mil, e 1.200 precisa. O arquivo está com 1.200. É uma resposta de exemplo: sem o `Else`, com a aprovação já começando em `.F.`, também funciona.

## O código da aula

| Fonte | Linguagem | O que observar |
|---|---|---|
| [SomaTres.prw](SomaTres.prw) | ADVPL | `For`: o contador, que é `Local`, e o acumulador |
| [SomaPed.prw](SomaPed.prw) | ADVPL | o contador diz qual é o item, e o `Do Case` escolhe o valor |
| [CabeMil.prw](CabeMil.prw) | ADVPL | `While`: quantas cadeiras de R$ 300 cabem em um pedido sem passar de mil |
| [SomaDeTresItens.tlpp](SomaDeTresItens.tlpp) | TLPP | o mesmo `For`, com nomes longos e o tipo escrito com `as` |

As linhas com `ConOut` mostram o resultado no console; as que estão dentro do laço mostram cada volta. O `Do Case` com o valor de cada item é provisório: com muitos itens, eles vão ficar em uma lista, que é assunto da aula 10.

## Para executar

Se você já tem um ambiente de teste, compile os fontes e execute cada função. O resultado aparece no console do AppServer:

| Execute | Resultado |
|---|---|
| `U_SomaTres` | totais 25, 50 e 75; `Contador na saida: 4` e `Total: 75` |
| `U_SomaPed` | valores 25, 100 e 600; `Total do pedido: 725` |
| `U_CabeMil` | totais 300, 600 e 900; `Cabem 3 cadeiras, total 900` |
| `U_SomaDeTresItens` | totais 25, 50 e 75; `Total: 75` |
| `U_RegraDeAprovacao` | `Precisa de aprovacao: .T.` |

Se você ainda não tem o ambiente, só leia o código. Vamos preparar tudo no módulo 3.

## Erros comuns

| Situação | O que acontece |
|---|---|
| Esquecer o `Next` ou o `EndDo` | não compila: `Unclosed control structures` |
| Usar um contador que não é `Local` no `For` | o compilador avisa: `For variable is not Local` |
| Nada dentro do `While` muda a resposta | loop infinito: compila sem aviso, e o programa fica preso |
| Zerar o acumulador dentro do laço | no fim, sobra só o último valor |

## Exercício

Some um pedido de quatro itens:

| Item | Quantidade e preço |
|---|---|
| 1 | 10 canetas a R$ 2,50 |
| 2 | 5 cadernos a R$ 20 |
| 3 | 2 caixas de papel a R$ 300 |
| 4 | 3 cartuchos de tinta a R$ 120 |

1. Declare as variáveis, com o total começando em zero.
2. Escreva um `For` de 1 até 4. Dentro dele, um `Do Case` com o valor de cada item e a linha que soma no total.
3. No papel, anote quanto vale o total em cada volta.
4. Depois do laço, coloque a regra da aula 7: o pedido precisa de aprovação?

Guarde o arquivo: ele também vai rodar na aula 16. A correção abre a aula 9.
