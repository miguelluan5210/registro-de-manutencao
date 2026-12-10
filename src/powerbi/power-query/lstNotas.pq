let
    Fonte = SharePoint.Tables("https://empresa.sharepoint.com/sites/salas", [ApiVersion = 15]),
    #"e375f66a-694c-448e-a1fa-a5366a65e345" = Fonte{[Id="e375f66a-694c-448e-a1fa-a5366a65e345"]}[Items],
    #"Colunas Removidas" = Table.RemoveColumns(#"e375f66a-694c-448e-a1fa-a5366a65e345",{"FileSystemObjectType", "Id", "ServerRedirectedEmbedUri", "ServerRedirectedEmbedUrl", "ContentTypeId", "OData__ColorTag", "ComplianceAssetId", "ID", "Modified", "Created", "AuthorId", "EditorId", "OData__UIVersionString", "Attachments", "GUID", "FirstUniqueAncestorSecurableObject", "RoleAssignments", "AttachmentFiles", "ContentType", "GetDlpPolicyTip", "FieldValuesAsHtml", "FieldValuesAsText", "FieldValuesForEdit", "File", "Folder", "LikedByInformation", "ParentList", "Properties", "Versions", "Author", "Editor"}),
    #"Colunas Renomeadas" = Table.RenameColumns(#"Colunas Removidas",{{"Title", "Nome"}, {"field_3", "Turno"}, {"field_4", "Nota"}, {"field_7", "Cartão"}, {"field_8", "Forno"}, {"field_9", "Grupo"}, {"field_10", "Descrição"}, {"field_11", "Status"}, {"field_12", "Semana Programada"}, {"field_13", "Tipo de Cartão"}, {"field_14", "Prioridade"}, {"field_15", "Programado/Corretiva"}}),
    #"Personalização Adicionada" = Table.AddColumn(
    #"Colunas Renomeadas",
    "Descrição_Limpa",
    each
        if [Descrição] = null then null
        else if Text.StartsWith([Descrição], "<div")
        then Text.BetweenDelimiters([Descrição], ">", "</div>")
        else [Descrição]
),
    #"Linhas em Branco Removidas" = Table.SelectRows(#"Personalização Adicionada", each not List.IsEmpty(List.RemoveMatchingItems(Record.FieldValues(_), {"", null})))
in
    #"Linhas em Branco Removidas"
