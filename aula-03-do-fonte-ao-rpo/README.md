# Aula 3: Do fonte ao RPO

Por que salvar o arquivo não basta para o Protheus mudar.

| Peça | O que é |
|---|---|
| Fonte | o texto que você escreve, em um arquivo `.prw` ou `.tlpp` |
| Compilar | conferir o texto e transformar em algo que o AppServer executa |
| RPO | o repositório de objetos: guarda os programas já compilados |
| AppServer | compila o fonte e executa o que está no RPO |

## O código da aula

[PedidoRegras.tlpp](PedidoRegras.tlpp) traz a função `PedidoPrecisaAprovar`. Ela recebe o valor do pedido e responde se ele precisa de aprovação: verdadeiro (`.T.`) quando passa de mil reais, falso (`.F.`) quando não passa.

Não precisa entender cada linha agora: tipos, `If` e funções têm aula própria no módulo 2.

## Para executar

Se você já tem um ambiente de teste, compile o fonte e execute `U_ZTAula03`. O resultado aparece no console do AppServer:

```
AULA03 valor 1000 = .F.
AULA03 valor 5000 = .T.
```

Depois, repita as duas situações do vídeo:

1. Troque `1000` por `10000` na linha do `If`, só salve e execute de novo. O resultado não muda, porque o RPO continua com a versão anterior.
2. Agora compile e execute. O fonte compila sem erro, mas o pedido de 5.000 passa sem aprovação: a compilação confere a escrita, não a regra.

No fim, volte para `1000` e compile outra vez.

> Compilar pode derrubar quem está conectado, dependendo da configuração do servidor. Use sempre um ambiente de teste.

Se você ainda não tem o ambiente, só leia o código. Vamos preparar tudo no módulo 3.

## Exercício

Liste os fontes que o Pedido Interno de Materiais deve ter:

1. Pense nas partes do sistema: as regras, a tela, a ligação com Compras e o que mais você imaginar.
2. Para cada fonte, escreva um nome e uma frase dizendo o que ele faz.
3. Se a frase ficar comprida demais, talvez sejam dois fontes.

Guarde a lista junto com o desenho da aula 2. A correção abre a aula 4.
