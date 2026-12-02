let
    Arquivo = Csv.Document(File.Contents("C:\CAMINHO\dataset_sorvetes_gourmet_exoticos.csv"), [Delimiter=";", Encoding=65001, QuoteStyle=QuoteStyle.Csv]),
    Cabecalhos = Table.PromoteHeaders(Arquivo, [PromoteAllScalars=true]),
    LimparTexto = Table.TransformColumns(Cabecalhos, {
        {"Loja", each Text.Proper(Text.Lower(Text.Trim(Text.Clean(_)))), type text},
        {"Cidade", each Text.Proper(Text.Lower(Text.Trim(Text.Clean(_)))), type text},
        {"Canal", each Text.Proper(Text.Lower(Text.Trim(Text.Clean(_)))), type text},
        {"Sabor", each Text.Proper(Text.Lower(Text.Trim(Text.Clean(_)))), type text},
        {"Tamanho", each Text.Proper(Text.Lower(Text.Trim(Text.Clean(_)))), type text}
    }),
    Tipos = Table.TransformColumnTypes(LimparTexto, {
        {"ID_Venda", type text}, {"Data_Venda", type date}, {"Loja", type text}, {"Cidade", type text},
        {"Canal", type text}, {"Sabor", type text}, {"Tamanho", type text}, {"Unidades", Int64.Type},
        {"Preco_Unitario_R$", Currency.Type}, {"Receita_Total_R$", Currency.Type}
    }, "pt-BR"),
    SemDuplicatas = Table.Distinct(Tipos, {"ID_Venda"})
in
    SemDuplicatas