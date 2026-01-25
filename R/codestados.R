#' @title Codigos, siglas e nomes dos estados brasileiros
#' @author Fúlvio B. Nedel
#' @description Lista as siglas e nomes dos estados e Distrito Federal do Brasil segundo seu código no IBGE. Com isso, permite a decodificação do código do IBGE para a sigla ou nome da Unidade da Federação.
#' @examples
#' estados()
#' estados()[,2]
#' estados()$siglauf
#' estados()[,3]
#' estados()$nomeuf
#'
estados <- function(){
  data.frame(coduf = c(11:17, 21:29, 31:33, 35, 41:43, 50:53),
        siglauf = c("RO", "AC", "AM", "RR", "PA", "AP", "TO", "MA", "PI", "CE", "RN", "PB", "PE", "AL", "SE", "BA", "MG", "ES", "RJ", "SP", "PR", "SC", "RS", "MS", "MT", "GO", "DF"),
        nomeuf = c("Rondônia", "Acre", "Amazonas", "Roraima", "Pará", "Amapá", "Tocantins", "Maranhão", "Piauí", "Ceará", "Rio Grande do Norte", "Paraíba", "Pernambuco", "Alagoas", "Sergipe", "Bahia", "Minas Gerais", "Espírito Santo", "Rio de Janeiro", "São Paulo", "Paraná", "Santa Catarina", "Rio Grande do Sul", "Mato Grosso do Sul", "Mato Grosso", "Goiás", "Distrito Federal")
        )
}

