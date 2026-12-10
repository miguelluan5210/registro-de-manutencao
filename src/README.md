# src/ — código anonimizado

Aqui está o código do projeto, tirado direto dos arquivos que uso no trabalho. Troquei por valores genéricos tudo que identifica a empresa: endereços do SharePoint, servidores, bancos, nomes de tabelas, listas e views, e-mails, IDs de listas e conexões, códigos de sala, numeração dos fornos e nomes de fornecedores. A lógica está igual à original.

## Por onde começar

- `powerapps/scrCadastro.pa.yaml` e `scrEdição.pa.yaml`: a validação do forno e dos campos, e a regra de quem pode editar cada nota
- `powerbi/medidas.dax`: as medidas do painel (status, fechamento, ranking por grupo e por forno)

## powerapps/

Telas do app em Power Fx (.pa.yaml).

- `App.pa.yaml`: configuração geral e fórmulas nomeadas
- `scrCadastro.pa.yaml`: cadastro de nota, com validação
- `scrConsulta.pa.yaml`: consulta e filtros das notas
- `scrEdição.pa.yaml`: edição, com controle de permissão

## powerbi/

Medidas e colunas DAX e consultas Power Query.

- `colunas-calculadas.dax`: colunas calculadas do modelo
- `medidas.dax`: todas as medidas, separadas por tabela
- `tabelas-calculadas.dax`: tabelas calculadas (calendário, auxiliares)
- `power-query/`: uma consulta por tabela do modelo, com as fontes e os tratamentos

O código não roda sozinho: depende das listas, do banco e das conexões da empresa, que não estão aqui.
