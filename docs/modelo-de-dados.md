# Modelo de dados

[← Voltar ao README](../README.md)

Uma lista no SharePoint, com uma linha por nota.

| Campo | Regra |
|---|---|
| Nota | Número da nota de manutenção, com 8 ou 9 dígitos |
| Nº do cartão | 5 dígitos |
| Forno | Número dentro das faixas válidas da área |
| Grupo | Preenchido pelo forno |
| Data | Data de abertura |
| Turno | Turno 1, 2 ou 3 |
| Tipo de cartão | Cor do cartão (ex.: vermelho, azul) |
| Prioridade | Baixa ou Alta |
| Matrícula do operador | Só números. Precisa existir na base de funcionários |
| Nome do operador | Vem da base de funcionários pela matrícula |
| Tipo de manutenção | Mecânica ou Elétrica |
| Programado / corretiva | Natureza da manutenção |
| Status | Aguardando programação, Programado ou Concluído |
| Semana programada | 1 a 53. Obrigatória pra Programado e Concluído, vazia pra Aguardando programação |
| Descrição | Texto livre, obrigatório |

## Dados de exemplo

[`examples/dados_ficticios/notas.csv`](../examples/dados_ficticios/notas.csv) tem notas inventadas nesse formato.
