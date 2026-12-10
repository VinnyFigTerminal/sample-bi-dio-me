let
    Fonte = Excel.Workbook(Web.Contents("https://raw.githubusercontent.com/julianazanelatto/power_bi_analyst/b010c1874a183a0fb4b831e76dc68b9b872becec/dataset/Financial%20Sample.xlsx"), null, true),
    Tabela = Fonte{[Item="financials", Kind="Table"]}[Data],
    NomesLimpos = Table.TransformColumnNames(Tabela, Text.Trim),
    Tipos = Table.TransformColumnTypes(NomesLimpos, {
        {"Segment", type text}, {"Country", type text}, {"Product", type text},
        {"Discount Band", type text}, {"Units Sold", type number},
        {"Manufacturing Price", type number}, {"Sale Price", type number},
        {"Gross Sales", type number}, {"Discounts", type number},
        {"Sales", type number}, {"COGS", type number}, {"Profit", type number},
        {"Date", type date}, {"Month Number", Int64.Type},
        {"Month Name", type text}, {"Year", Int64.Type}
    }),
    AnoMes = Table.AddColumn(Tipos, "AnoMes", each Date.ToText([Date], "yyyy-MM"), type text),
    Ordem = Table.AddColumn(AnoMes, "AnoMesOrdem", each Date.Year([Date])*100 + Date.Month([Date]), Int64.Type)
in
    Ordem
