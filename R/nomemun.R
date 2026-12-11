#' @title Nome do município
#' @aliases nomemun
#'
#' @description
#' Nomeia municípios brasileiros em um banco de dados contendo uma variável com os seis primeiros dígitos do código IBGE do município.
#'
#' @param banco banco Nome do banco de dados
#' @param variavel Variável Nome da variável com o código IBGE do(s) município(s)
#'
#' @examples
#' data("RDRS2019")
#' str(RDRS2019[9])
#' nomemun(RDRS2019, MUNIC_RES)[9:10] |> head()
#' with(nomemun(RDRS2019, MUNIC_RES)[9:10], table(nomemun))
#' nomemun(RDRS2019, MUNIC_RES)[9:10] |>
#'   dplyr::filter(nomemun == "Cerro Largo")
#'
#' @importFrom dplyr left_join relocate any_of
#' @export
#'
nomemun <- function(banco, variavel) {
  nomevar <- deparse(substitute(variavel))
  lugar <- territorio()[,1:2]
  names(lugar)[1] <- nomevar
  if(!is.character(banco[1])) {
    banco[,1] <- as.character(banco[,1])
  }
  if("nomemun" %in% names(banco))
    names(banco)[which(names(banco) == "nomemun")] <- "nomemun.original"

  banco <- banco |>
    left_join(lugar) |>
    relocate(nomemun, .after = any_of(nomevar))
  droplevels(banco)
  banco$nomemun <- banco$nomemun |>
    factor(levels = sort(levels(banco$nomemun)))
  droplevels(banco)
}

