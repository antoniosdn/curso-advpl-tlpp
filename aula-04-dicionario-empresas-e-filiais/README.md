# Aula 4: Dicionário, empresas e filiais

Como o Protheus organiza os dados, e por que dois pedidos com o mesmo número não se misturam.

| Peça | O que é | No arquivo de gavetas |
|---|---|---|
| Tabela | guarda um assunto só, como produtos ou clientes | a gaveta |
| Registro | cada item guardado na tabela | a ficha |
| Campo | cada informação do registro | o espaço da ficha |
| Índice | uma ordem de busca já preparada | o caminho até a ficha |
| Campo filial | diz de qual filial é o registro | a etiqueta da ficha |
| Dicionário de dados | descreve as tabelas, os campos e os índices | a planta do arquivo |

Esta aula não tem código. A programação começa na aula 5.

## Os nomes da aula

| Nome | O que é |
|---|---|
| `SA1` | tabela de clientes |
| `SB1` | tabela de produtos |
| `B1_COD` | código do produto |
| `B1_DESC` | descrição do produto |
| `SX2` | parte do dicionário com a lista das tabelas |
| `SX3` | parte do dicionário com os campos |
| `SIX` | parte do dicionário com os índices |

O começo do nome do campo mostra a tabela: `B1_COD` é da `SB1`.

## Exclusiva ou compartilhada

| Modo | Quem enxerga | Campo filial |
|---|---|---|
| Exclusiva | cada filial enxerga os próprios registros | código da filial |
| Compartilhada | todas as filiais enxergam os mesmos registros | em branco |

O modo de cada tabela fica na `SX2` e pode mudar de uma empresa para outra. Por isso, consulte sempre.

## Filial e grupo de empresas

Filial é uma marca na ficha. Grupo é outro arquivo, com as próprias tabelas. No banco de dados, o nome costuma juntar a tabela, o código do grupo e um zero:

| Grupo | Produtos no banco | No seu código |
|---|---|---|
| 01 | `SB1010` | `SB1` |
| 02 | `SB1020` | `SB1` |

## As tabelas do projeto

O Pedido Interno de Materiais usa duas tabelas, ligadas pela filial e pelo número do pedido:

| Tabela | Guarda | Fichas |
|---|---|---|
| `ZPC` | o cabeçalho | uma por pedido |
| `ZPI` | os itens | uma por material |

Os nomes são provisórios. Tabela criada pela empresa começa com `SZ` ou com `Z`, e antes de criar é preciso conferir se o nome está livre no seu ambiente. Vamos criar as duas na aula 17.

## Exercício

Desenhe as duas tabelas do Pedido Interno de Materiais:

1. Na primeira, liste os campos do cabeçalho: o que aparece uma vez só no pedido.
2. Na segunda, liste os campos dos itens: o que se repete a cada material.
3. Lembre da regra: acima de R$ 1.000, o pedido precisa de aprovação. Que informações ele precisa guardar para isso funcionar?

Não se preocupe com nomes técnicos: escreva em português.

Guarde o desenho junto com o objetivo, o caminho e a lista de fontes. Com ele, você fecha o módulo 1. A correção abre a aula 5.
