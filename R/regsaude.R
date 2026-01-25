#' @title Nomeia as regiões de saúde
#' @aliases regional
#'
#' @description Inclui o nome da Região de Saúde do município numa base de dados com municípios brasileiros identificados pelo código do IBGE em variável de nome `CO_MUNICIP`.
#'
#' @param x objeto da classe `data.frame` com pelo menos uma variável, de nome `CO_MUNICIP`, com o código IBGE do município
#' @export

regional <- function(x){
  regional = regiao[, c("CO_MUNICIP", "CO_REGSAUD", "nomeregsaude")]
  regiao <- merge(x, regional)
  return(regiao)
}


#'
#' @title Nomeia as microrregiões do IBGE
#' @aliases microreg
#'
#' @description Inclui o nome da Microrregião do IBGE do município numa base de dados com municípios brasileiros identificados pelo código do IBGE em variável de nome `CO_MICIBGE`.
#'
#' @param x objeto da classe `data.frame` com pelo menos uma variável, de nome `CO_MICIBGE`, com o código da Microrregião do IBGE a que pertence o município.
#' @export

microreg <- function(x){
  microreg = regiao[, c("CO_MUNICIP", "CO_MICIBGE", "nomemicibge")]
  regiao <- merge(x, microreg)
  return(regiao)
}
