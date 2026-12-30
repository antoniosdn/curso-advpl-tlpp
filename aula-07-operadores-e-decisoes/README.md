# Aula 7: Operadores e decisões

Como comparar valores, escolher entre dois caminhos com `If` e entre vários com `Do Case`.

| Sinal | O que faz |
|---|---|
| `:=` | guarda um valor na variável |
| `>` e `>=` | maior; maior ou igual |
| `<` e `<=` | menor; menor ou igual |
| `==` | igual |
| `!=` | diferente |
| `.And.` | e: as duas respostas precisam ser verdadeiras |
| `.Or.` | ou: basta uma ser verdadeira |
| `.Not.` | inverte a resposta |

Toda comparação responde `.T.` (verdadeiro) ou `.F.` (falso). Com textos, o `=` sozinho só confere o começo: para comparar, use `==`. E compare valores do mesmo tipo.

## Resposta do exercício 6

[ResumoCorrigido.tlpp](ResumoCorrigido.tlpp) declara como `Local` a variável de cada função, e a segunda ganha um nome melhor, `nLinhas`. É uma resposta de exemplo: se você manteve o nome da quantidade nas duas funções, mas com `Local` em cada uma, também funciona. Só trocar o nome, sem declarar, não basta.

## O código da aula

| Fonte | Linguagem | O que observar |
|---|---|---|
| [Compara.prw](Compara.prw) | ADVPL | os seis operadores de comparação e a diferença entre `=` e `==` com textos |
| [ConfQtd.prw](ConfQtd.prw) | ADVPL | `If` e `Else`: só um dos dois caminhos é executado |
| [ItemOk.prw](ItemOk.prw) | ADVPL | `.And.`, `.Or.` e `.Not.` |
| [SitPed.prw](SitPed.prw) | ADVPL | `Do Case`: entra no primeiro caso verdadeiro, de cima para baixo |
| [ConfereQuantidade.tlpp](ConfereQuantidade.tlpp) | TLPP | o mesmo `If`, com nomes longos e o tipo escrito com `as` |

As linhas com `ConOut` mostram o resultado no console. No `ItemOk.prw`, a regra de que o pedido pendente ou rejeitado pode ser alterado é só um exemplo desta aula, para mostrar o `.Or.`; não é uma regra do Protheus.

## Para executar

Se você já tem um ambiente de teste, compile os fontes e execute cada função. O resultado aparece no console do AppServer:

| Execute | Resultado |
|---|---|
| `U_Compara` | oito linhas, cada uma com `.T.` ou `.F.`. Tente prever antes de executar |
| `U_ConfQtd` | `Quantidade certa` |
| `U_ItemOk` | `O item esta completo`, `O pedido pode ser alterado` e `O pedido ainda nao foi aprovado` |
| `U_SitPed` | `Situacao: Aprovado` |
| `U_ConfereQuantidade` | `Quantidade certa` |
| `U_ResumoCorrigido` | `Linhas do pedido: 3` e `Quantidade de canetas: 10` |

Se você ainda não tem o ambiente, só leia o código. Vamos preparar tudo no módulo 3.

## Erros comuns

| Situação | O que acontece |
|---|---|
| Comparar um número com um texto, em ADVPL | o programa para: `type mismatch on compare` |
| Usar `=` para comparar textos | pode dar verdadeiro só porque o começo é igual |
| Esquecer o `EndCase` | não compila: `Unclosed control structures` |
| Perguntar primeiro o caso mais amplo no `Do Case` | o programa entra nele e não chega ao caso seguinte |

## Exercício

Declare duas variáveis: o valor total do pedido e uma lógica, que diz se ele precisa de aprovação. Depois, escreva a decisão: acima de R$ 1.000, precisa; senão, não precisa.

Teste no papel com três pedidos: 850, 1.000 e 1.200. Quais precisam de aprovação?

Guarde o código: essa regra vai com a gente até o fim do curso. A correção abre a aula 8.
