# Aula 2: Como o Protheus funciona

O caminho de um clique em "Salvar", da tela até o banco de dados.

| Parada | Trabalho |
|---|---|
| SmartClient | mostra a tela e recolhe o que foi digitado |
| AppServer | executa o programa: é aqui que o seu código roda |
| DBAccess | traduz os comandos de tabela do ADVPL para SQL |
| Banco de dados | guarda os dados |

## O código da aula

[VerPed.prw](VerPed.prw) traz a função `VerPed`, que aparece no AppServer. Ela confere o pedido e responde se ele foi recusado, se precisa de aprovação ou se pode ser gravado.

Não precisa entender cada linha agora: `If`, funções e listas têm aula própria no módulo 2. A lista de materiais é fictícia, e o programa não acessa o banco.

## Para executar

Se você já tem um ambiente de teste, compile o fonte e execute `U_ZTVERPED`. O resultado aparece no console do AppServer:

```
AULA02 item inexistente = Recusado
AULA02 quantidade zero = Recusado
AULA02 valor 1000 = Pode gravar
AULA02 valor 1000,01 = Precisa aprovar
```

Se você ainda não tem o ambiente, só leia o código. Vamos preparar tudo no módulo 3.

## Exercício

Desenhe o caminho do Pedido Interno de Materiais, da tela até o banco:

1. Faça quatro caixas, uma para cada parada.
2. Embaixo de cada uma, escreva o que acontece com o pedido.
3. Desenhe a volta.

Guarde o desenho: ele é a solução do seu projeto. A correção abre a aula 3.
