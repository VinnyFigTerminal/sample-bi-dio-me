# Sample BI DIO — relatório interativo

Projeto Power BI com duas páginas sobre a Financial Sample do curso de Juliana Zanelatto. Abra [Financials.pbip](Financials.pbip) no Power BI Desktop.

## Páginas

- **Visão de vendas:** indicadores de vendas, unidades, descontos, custo e lucro; evolução mensal; vendas por produto, segmento e país.
- **Análise de lucratividade:** lucro, margem e taxa de desconto; evolução mensal; lucro por país e segmento; margem por produto.

O menu lateral usa botões com imagem para navegar entre as páginas. Segmentadores de ano, país e segmento são sincronizados. Seis indicadores alternam pares de visuais sobre o mesmo assunto: barras/rosca, ranking/treemap e gráfico/tabela. As alternâncias preservam os filtros selecionados.

## Dados e medidas

A consulta Power Query importa a tabela `financials` do [arquivo público Financial Sample.xlsx](https://github.com/julianazanelatto/power_bi_analyst/blob/b010c1874a183a0fb4b831e76dc68b9b872becec/dataset/Financial%20Sample.xlsx). A URL está fixada na revisão `b010c1874a183a0fb4b831e76dc68b9b872becec`. O modelo contém medidas DAX para vendas, lucro, unidades, descontos, custo, margem e taxa de desconto. Os dados são carregados ao clicar em **Atualizar** no Desktop.

Totais sem filtros, conferidos na planilha de origem:

| Indicador | Valor |
| --- | ---: |
| Registros | 700 |
| Vendas | 118.726.350,26 |
| Lucro | 16.893.702,26 |
| Unidades vendidas | 1.125.806 |

Os valores financeiros usam a unidade monetária da amostra. Enterprise apresenta prejuízo de 614.545,62; a segunda página usa barras e tabela para preservar o sinal negativo.

## Validação

Os 67 arquivos de projeto com esquema JSON passaram na validação oficial. O autor confirmou que `Financials.pbip` abriu no Desktop sem erro, a atualização mostrou cerca de **118,73 milhões** em vendas e os botões, indicadores e filtro de 2014 funcionaram nas duas páginas. As imagens dos botões estão na pasta de recursos do relatório.

A ferramenta de automação local falhou ao iniciar, então a conferência visual no Desktop foi realizada pelo usuário. A publicação no Power BI Service ainda precisa ser confirmada e o endereço do relatório, registrado. Consulte [publicação](docs/publicacao.md).

## Estrutura

- `Financials.Report/`: páginas, visuais, indicadores e imagens.
- `Financials.SemanticModel/`: modelo de dados e consulta.
- `dax/` e `power-query/`: expressões legíveis.
- `analysis/`: conferência dos totais da base.
- `docs/`: especificação dos controles, validação e publicação.

O relatório foi reconstruído com base no desafio e no arquivo de referência `Módulo 2/Desafio de Projeto/relatrio criativo.pbix` do [repositório do curso](https://github.com/julianazanelatto/power_bi_analyst). Não é uma cópia do PBIX original. Projeto de estudos de [VinnyFigTerminal](https://github.com/VinnyFigTerminal).
