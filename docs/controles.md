# Páginas e controles

## Navegação

Os botões com imagem **VENDAS** e **LUCRO** aparecem na barra lateral das duas páginas e levam, respectivamente, a `vendas` e `lucratividade`.

## Segmentadores

Ano, país e segmento ocupam a barra lateral e compartilham grupos de sincronização entre páginas. As alternâncias de visuais usam indicadores que atualizam apenas a visibilidade dos dois visuais envolvidos, sem aplicar um novo estado de dados.

## Alternância por assunto

| Página | Botões | Visuais |
| --- | --- | --- |
| Vendas | Barras / Rosca | Vendas por segmento |
| Vendas | Ranking / Treemap | Vendas por país |
| Lucratividade | Gráfico / Tabela | Lucro por segmento |

No Power BI Desktop, acione botões com **Ctrl+clique**. No relatório publicado, use clique normal.

## Dicas de ferramentas

- Vendas por produto: unidades e lucro.
- Evolução de vendas: lucro e margem.
- Vendas por país: unidades e lucro.
- Lucro por país: vendas e margem.
- Lucro por segmento: vendas e margem.

Confira o comportamento dos mapas e dos filtros após qualquer alteração do modelo. Este projeto prioriza barras e tabela para comparações de lucro, porque o segmento Enterprise tem valor negativo.
