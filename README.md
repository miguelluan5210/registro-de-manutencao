# Registro de Manutenção · Power Platform

Controle das notas de manutenção de uma área industrial. Substituí a planilha que era usada antes por um app em **Power Apps**, que roda dentro do próprio relatório do **Power BI**, com os dados numa lista do **SharePoint**.

> Versão de portfólio. Nomes, endereços e fontes de dados foram trocados ou removidos, e os dados de exemplo são fictícios. Nas imagens, a marca da empresa, os números das notas, os nomes dos operadores e as descrições foram borrados.

**In English:** Maintenance notes control for an industrial area. A Power Apps app embedded in the Power BI report replaced the old spreadsheet, with edit permissions, field validation and automatic fill of what the system already knows. Portfolio version: names, data sources and data were replaced or removed.

![Dashboard de notas](assets/screenshots/01-dashboard.png)


## O desafio técnico

O ponto novo aqui foi colocar o Power Apps dentro do Power BI: o mesmo relatório serve pra analisar e pra lançar. Do lado do processo, o desafio era acabar com as alterações indevidas da planilha sem complicar o uso: permissão pra editar e excluir, validação de cada campo, preenchimento automático do que o sistema já sabe (grupo e nome do operador) e conferência antes de excluir.

---

## O problema

As notas de manutenção da área ficavam numa planilha do Excel compartilhada, e isso trazia dois problemas:

- **Qualquer pessoa alterava o que não devia:** status, datas e dados de notas de outras pessoas. Não tinha como garantir que o registro era confiável.
- **Não havia visão gerencial:** a planilha guardava as notas, mas não mostrava status, concentração por grupo ou forno, evolução no tempo nem distribuição por operador e prioridade.

## A solução

| Peça | Papel |
|---|---|
| **App (Power Apps)** | Cadastro, consulta, edição e exclusão das notas, com validação e permissão |
| **SharePoint** | Lista única com as notas |
| **Power BI** | Dashboard com indicadores e gráficos, e uma página com o app embutido pra lançar e editar sem sair do relatório |

## Como funciona na prática

1. Quem abre a nota preenche no app: número da nota, número do cartão, forno, data, turno, tipo de cartão, prioridade, matrícula do operador, tipo de manutenção, programada ou corretiva, e a descrição.
2. O app valida cada campo antes de gravar. O grupo é preenchido automaticamente pelo forno, e o nome do operador vem da base de funcionários pela matrícula.
3. Toda nota nasce como **Aguardando programação**. Só usuários autorizados editam a nota pra **Programado** ou **Concluído**, informando a semana programada.
4. No Power BI, a gestão acompanha os cartões abertos, as notas concluídas e pendentes, o percentual de conclusão, o status, as notas por grupo, por forno, por operador e por prioridade, e a evolução mensal.
5. O botão **Abrir / Editar Nota** leva pra página do relatório onde o app está embutido.

![Nova nota](assets/screenshots/02-nova-nota.png)

## Decisões técnicas

**1. Permissão em vez de planilha aberta.** Qualquer usuário cria e consulta notas, mas editar e excluir é só pra usuários autorizados. Isso resolveu as alterações indevidas que aconteciam no Excel.

**2. Validação campo a campo.** O app confere os formatos antes de gravar e, quando algo está errado, explica o que corrigir:
- nota com 8 ou 9 dígitos;
- cartão com exatamente 5 dígitos;
- forno dentro das faixas válidas da área;
- matrícula só com números e existente na base de funcionários;
- semana programada de 1 a 53, obrigatória pra Programado ou Concluído e proibida pra Aguardando programação.

Os campos inválidos ficam com a borda vermelha.

**3. Menos digitação, menos erro.** O grupo vem do forno, o nome do operador vem da matrícula e o status inicial é fixo. Assim o usuário não tem como digitar errado o que o sistema já sabe.

**4. Exclusão com conferência.** Antes de excluir, o app verifica se tem conexão, se a nota ainda existe e se ela não foi alterada por outra pessoa desde que foi selecionada. Se mudou, a exclusão é cancelada.

**5. Gravação confirmada.** Depois de salvar, o app confere se o SharePoint devolveu o registro. Se der erro, os dados digitados continuam na tela e o app avisa antes de sair no meio de um salvamento.

**6. App dentro do Power BI.** Com o visual do Power Apps, o mesmo relatório serve pra analisar e pra lançar. O usuário não precisa trocar de ferramenta.

## Tecnologias

| Ferramenta | Como usei |
|---|---|
| **Power Apps** (canvas) | 3 telas (cadastro, consulta e edição), validação com `IsMatch`, permissão por usuário, `Patch` com confirmação |
| **SharePoint Online** | Lista das notas e base de funcionários |
| **Power BI** | Dashboard com cartões, gráficos e tabela, medidas DAX de status e conclusão, visual do Power Apps embutido |

## Limitações conhecidas

- A lista de usuários autorizados está dentro do app. Mudar quem pode editar exige publicar o app de novo.
- O dashboard atualiza uma vez por dia. O app grava na hora, mas os gráficos só mostram depois da atualização.
- Sistema simples, de uma área só. Não tem fluxo de aprovação nem histórico de alterações da nota.

## Estrutura do repositório

```
├── README.md
├── src/                      código anonimizado (veja src/README.md)
│   ├── powerapps/            telas do app em Power Fx (.pa.yaml)
│   └── powerbi/              medidas e colunas DAX e consultas Power Query
├── assets/screenshots/       telas do dashboard e do app (borradas)
├── docs/
│   └── modelo-de-dados.md    campos da lista e regras
└── examples/
    └── dados_ficticios/      CSV fictício no formato da lista
```

Os arquivos originais (o app exportado e o arquivo do Power BI) não estão aqui, porque pertencem à empresa. O código em `src/` foi tirado deles, com conexões, endereços, e-mails e nomes trocados por valores genéricos.

## Autor

**Miguel Santos.** Estudante de Química Industrial e estagiário de Engenharia de Processos na indústria. Trabalho entre processo e dados, com Power Platform, Power BI e SQL.

Transformei a planilha de notas no app e no dashboard: modelo da lista, validações, permissões e indicadores.

[LinkedIn](https://www.linkedin.com/in/miguellsantos) · [GitHub](https://github.com/miguelluan5210)
