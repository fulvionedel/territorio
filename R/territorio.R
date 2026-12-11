#' @title Classifica os municípios nas unidades administrativas e de saúde brasileiras
#' @aliases territorio
#' @export
#'
#' @description Classifica os municípios brasileiros em divisões territoriais do IBGE usadas pelos Sistemas de Informação do SUS
#' @note O arquivo na "Transferência de arquivos" ou no servidor `ftp` do DATASUS fala em "base territorial 2005", mas inclui um município criado em 2009 e cinco em 2013. Esses municípios podem ser excluídos com o argumento `ano` (v. `Arguments`).
#'
#' @param local Seleciona a Unidade da Federação (UF). A sigla da UF deve estar em mmaiúsculas e entre aspas. "Brasil" (padrão) inclui todos os municípios.
#' @param ano Exclui municípios com data de instalação posterior ao ano de escolha. O padrão é 2013.
#' @param tipo "curto" (padrão) retorna um banco com oito variáveis, qualquer outra opção (deve ir entre aspas, simples ou duplas) retorna um banco com 30 variáveis
#'
#' @examples
#' # Criar um data frame com todos os municípios brasileiros:
#' territorio() |>
#'   str()
#' # ou
#' territorio("Brasil") |>
#'   str()
#'
#' # Criar um data frame com os municípios do Rio Grande do Sul:
#' territorio(local = "RS") |>
#'   str()
#' territorio(local = "RS", ano = 2010) |>
#'   str()
#'
#' # Com todas as variáveis, para Santa Catarina:
#' territorio("SC", tipo = "longo") |>
#'   str()
#' territorio("SC", ano = 2012) |>
#'   str()
#'
#'
#'
territorio <- function (local = "Brasil", ano = 2013, tipo = "curto")
  {
    # stopifnot(require(territorio, quietly=TRUE))
    # data("regiao")
    regiao <- droplevels(regiao[as.numeric(as.character(regiao$DT_INSTAL)) <= ano, ])

    if(local != "Brasil") {
      ufs <- estados()
      regiao <- merge(regiao, ufs, by.x = "CO_UF", by.y = "coduf")
      regiao <- regiao[regiao$siglauf == local, ]
    }

    if(tipo == "curto")
      CO_MUNICIP <- nomeregsaude <- NU_LATITUD <- NU_LONGIT <- NULL
      regiao <- subset(regiao, select = c(CO_MUNICIP:nomeregsaude, NU_LATITUD, NU_LONGIT))

    regiao <- droplevels(regiao)
    rownames(regiao) <- NULL

return(regiao)
}

