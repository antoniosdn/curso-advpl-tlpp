# Aula 5: Variáveis e tipos

Como guardar um valor enquanto o programa trabalha, e por que `"10" + "5"` dá `105`.

| Tipo | Letra | Exemplo | Quando usar |
|---|---|---|---|
| Caractere | `c` | `"Caneta azul"` | textos, códigos e números com zeros à esquerda |
| Número | `n` | `850.50` | valores que entram em conta; a casa decimal usa ponto |
| Data | `d` | `SToD("20270115")` | datas; somar 10 avança dez dias |
| Lógico | `l` | `.T.` ou `.F.` | sim ou não |

Na dúvida entre texto e número, pergunte: vou fazer conta com isso?

## O código da aula

Os mesmos quatro dados do cabeçalho do pedido, nas duas linguagens:

| Fonte | Linguagem | O que observar |
|---|---|---|
| [PedCab.prw](PedCab.prw) | ADVPL | nomes de até 10 caracteres; a primeira letra avisa o tipo |
| [CabecalhoDoPedido.tlpp](CabecalhoDoPedido.tlpp) | TLPP | nomes longos e o tipo escrito com `as` |

As linhas com `ConOut` não aparecem no vídeo: elas só mostram o resultado no console.

## Para executar

Se você já tem um ambiente de teste, compile os dois fontes e execute `U_PedCab` e `U_CabecalhoDoPedido`. Os dois mostram o mesmo resultado no console do AppServer:

```
Solicitante: Ana
Total: 950.5
Entrega: 15/01/27
Aprovado: .T.
```

O total começa em 850.50 e recebe mais 100.

Se você ainda não tem o ambiente, só leia o código. Vamos preparar tudo no módulo 3.

## Erros comuns

| Situação | O que acontece |
|---|---|
| Somar número com texto em ADVPL | compila, mas o programa para: `type mismatch on +` |
| Guardar texto em variável `as Numeric`, em TLPP | não compila: `Incompatible types between N and C` |
| Declarar sem valor em ADVPL | a variável fica com `Nil`, e somar com ela para o programa |

Declarou, já coloque um valor.

## Exercício

Declare as variáveis de um item do Pedido Interno de Materiais, uma para cada campo:

1. Número do pedido, item, produto, quantidade e preço unitário.
2. Para cada uma, escolha o nome, o tipo e um valor de exemplo.
3. A filial fica de fora por enquanto.

Escreva em qualquer editor de texto e guarde o arquivo: ele vai rodar na aula 16. A correção abre a aula 6.
