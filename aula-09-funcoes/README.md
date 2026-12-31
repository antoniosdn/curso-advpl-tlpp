# Aula 9: Funções

Como escrever uma função que recebe valores e devolve um resultado, como chamá-la e quando usar `User Function` ou `Static Function`.

| Parte | O que é |
|---|---|
| Parâmetro | o valor que entra, entre parênteses, na ordem da chamada |
| `Return` com um valor | o resultado que sai, entregue a quem chamou |
| `User Function` | pode ser chamada por outros arquivos, com `U_` na frente |
| `Static Function` | só atende o arquivo em que foi escrita, e é chamada sem `U_` |

A função recebe uma **cópia** do valor, nos tipos que você já conhece: mudar o parâmetro lá dentro não muda a variável de quem chamou. Quer o valor novo? Guarde o retorno.

Em ADVPL, o nome é cortado em 10 caracteres, e o `U_` entra na conta: sobram oito para o nome de uma `User Function`.

Quando criar uma função? Sempre que for copiar e colar uma conta ou uma decisão. E dê um trabalho só para cada uma.

## Resposta do exercício 8

[SomaDoPedido.tlpp](SomaDoPedido.tlpp) soma os quatro itens em um `For`, com um `Do Case`, e depois do `Next` aplica a regra com `If` e `Else`. O total passa por 25, 125, 725 e termina em 1.085: o pedido precisa de aprovação. É uma resposta de exemplo.

## O código da aula

| Fonte | Linguagem | O que observar |
|---|---|---|
| [TotItem.prw](TotItem.prw) | ADVPL | parâmetros, `Return` com valor e a chamada com `U_` |
| [CopiaQtd.prw](CopiaQtd.prw) | ADVPL | a função muda a cópia, e não a variável de quem chamou |
| [ValItem.prw](ValItem.prw) | ADVPL | uma `Static Function` responde a pergunta do `If` |
| [ValorDoItem.tlpp](ValorDoItem.tlpp) | TLPP | o tipo de cada parâmetro e o do retorno, com `as` |

As linhas com `ConOut` mostram o resultado no console.

## Para executar

Se você já tem um ambiente de teste, compile os fontes e execute cada função. O resultado aparece no console do AppServer:

| Execute | Resultado |
|---|---|
| `U_SomaDoPedido` | totais 25, 125, 725 e 1085; `Precisa de aprovacao: .T.` |
| `U_UsaItem` | `Canetas: 25` e `Papel: 600` |
| `U_UsaCopia` | `Quantidade: 10` e `Nova: 15` |
| `U_UsaVal` | `Dez canetas: 25`, `Quantidade zero: 0` e `Quantidade -3: 0` |
| `U_UsaValorDoItem` | `Dez canetas: 25` e `Quantidade zero: 0` |

Se você ainda não tem o ambiente, só leia o código. Vamos preparar tudo no módulo 3.

## Erros comuns

| Situação | O que acontece |
|---|---|
| Faltar um valor na chamada de `U_TotItem` | o parâmetro chega `Nil`, e a conta para: `type mismatch on *` |
| Chamar uma `User Function` sem o `U_` | compila, e para na execução: `cannot find function` |
| Chamar uma `Static Function` de outro arquivo | compila, e para na execução: `cannot find function` |
| Dois nomes em `.prw` iguais nos 10 primeiros caracteres, contando o `U_` | não compila: `Redefinition of function` |
| Em TLPP, prometer `as Numeric` e devolver um texto | não compila: `cannot convert from C to N` |

## Exercício

Separe o programa do exercício 8 em três funções:

1. A primeira calcula o total do pedido. Leve o laço para dentro dela e entregue o total no `Return`.
2. A segunda decide a aprovação: recebe um valor total e devolve verdadeiro ou falso. Acima de R$ 1.000, precisa de aprovação.
3. A terceira confere o pedido: chama a primeira, guarda o total e entrega esse total para a segunda.

Dê um nome novo para cada função, porque o compilador recusa nome repetido. No papel, teste a segunda com 850, 1.000 e 1.085.

Guarde o arquivo: ele vai ser compilado na aula 15. A correção abre a aula 10.
