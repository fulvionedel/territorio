#' @title Script -- Dados territoriais do SUS
#' @description Sintaxe para ler os arquivos com os territórios do SUS.
#' @format Um \code{data.frame} com 5.631 observações e 30 variáveis, contendo a base territorial com nomes e códigos do IBGE de municípios e regiões administrativas e de saúde brasileiras definidas usadas pelo DATASUS
#' @source Departamento de Informática do SUS -- DATASUS, ftp://ftp.datasus.gov.br/territorio/tabelas/base_territorial.zip
#'
#'
# Baixar os arquivos
#
# base_territorial = tempfile()
# download.file("ftp://ftp.datasus.gov.br/territorio/tabelas/base_territorial.zip", base_territorial)
# td <- tempdir()
#
# unzip(base_territorial, files="rl_municip_macsaud.dbf", overwrite=TRUE)
# fpath <- file.path(td, "rl_municip_macsaud.dbf")
# x = foreign::read.dbf(fpath)
# head(x)
#
#
# # Macrorregiões de saúde
# arquivos = unz(base_territorial, "base_territorial2005/rl_municip_macsaud.dbf")
# macsaude = foreign::read.dbf(unz(base_territorial, "base_territorial2005/rl_municip_macsaud.dbf"))
#
# file.remove("modI.xlsx")
#
# rm(saite)


# Os municípios com suas informações
munici <- foreign::read.dbf("base_territorial2005/tb_municip.dbf")

# Tabelas de relacionamento de códigos do município e agrupamentos maiores
rlmacsaude <- foreign::read.dbf("base_territorial2005/rl_municip_macsaud.dbf")
rlmicibge <- foreign::read.dbf("base_territorial2005/rl_municip_micibge.dbf")
rlregmetr <- foreign::read.dbf("base_territorial2005/rl_municip_regmetr.dbf")
rlregsaude <- foreign::read.dbf("base_territorial2005/rl_municip_regsaud.dbf")

# Bancos com os nomes dos agrupamentos maiores
macsaude <- foreign::read.dbf("base_territorial2005/tb_macsaud.dbf")
# macsaude = droplevels(macsaude[macsaude$CO_STATUS == "ATIVO", c(1,3)])
macsaude = macsaude[, c(1,3)]
names(macsaude)[2] = "nomemacsaude"

micibge <- foreign::read.dbf("base_territorial2005/tb_micibge.dbf")
micibge = micibge[, c(1,3)]
names(micibge)[2] = "nomemicibge"

regmetr <- foreign::read.dbf("base_territorial2005/tb_regmetr.dbf")
regmetr = regmetr[, c(1,4)]
names(regmetr)[2] = "nomeregmetr"

regsaude <- foreign::read.dbf("base_territorial2005/tb_regsaud.dbf")
regsaude = regsaude[, c(1,3)]
names(regsaude)[2] = "nomeregsaude"

# Juntar os códigos dos agrupamentos maiores com seus nomes
## Há diferença entre os níveis de CO_MACSAUD na tabela de relacionamento e no banco com os nomes:
# length(levels(macsaude$CO_MACSAUD))
# length(levels(rlmacsaude$CO_MACSAUD))
# levels(macsaude$CO_MACSAUD)[levels(macsaude$CO_MACSAUD) %in% levels(rlmacsaude$CO_MACSAUD) == FALSE]
# levels(rlmacsaude$CO_MACSAUD)[levels(rlmacsaude$CO_MACSAUD) %in% levels(macsaude$CO_MACSAUD) == FALSE]
# x = droplevels(macsaude[levels(macsaude$CO_MACSAUD) %in% levels(rlmacsaude$CO_MACSAUD) == FALSE, ])
# str(x)
macsaude = merge(rlmacsaude, macsaude)
micibge = merge(rlmicibge, micibge)
regmetr = merge(rlregmetr, regmetr)
regsaude = merge(rlregsaude, regsaude)

rm(rlmacsaude, rlmicibge, rlregmetr, rlregsaude)

# Resolver encodings pros diferentes sistemas operativos
if (grepl("utf", Sys.getlocale("LC_CTYPE"), ignore.case = TRUE)) {
      levels(munici$DS_NOME) = iconv(levels(munici$DS_NOME), from = "latin1", to = "utf8")
      levels(munici$DS_OBSERV) = iconv(levels(munici$DS_OBSERV), from = "latin1", to = "utf8")
      levels(macsaude$nomemacsaude) = iconv(levels(macsaude$nomemacsaude), from = "latin1", to = "utf8")
      levels(micibge$nomemicibge) = iconv(levels(micibge$nomemicibge), from = "latin1", to = "utf8")
      levels(regmetr$nomeregmetr) = iconv(levels(regmetr$nomeregmetr), from = "latin1", to = "utf8")
      levels(regsaude$nomeregsaude) = iconv(levels(regsaude$nomeregsaude), from = "latin1", to = "utf8")
}

# Identificar melhor o nome do municipio
# names(munici)[5]
names(munici)[5] = "nomemun"

# Formar uma base só
regiao <- merge(macsaude, micibge)
regiao <- merge(regiao, regmetr)
regiao <- merge(regiao, regsaude)
regiao <- merge(regiao, munici)
regiao <- regiao[substr(regiao$CO_MUNICIP, 3, 6) != "0000", ]
regiao <- droplevels(regiao)

# Colocar o nome do município ao lado do código
names(regiao)
regiao = regiao[ , c(1,13,2:12,14:34)]

# save(regiao, file = "../data/regiao.RData", compress = 'xz')
# save(regiao, file = "../data/regiao.RData")
save(regiao, file = "../R/sysdata.rda", compress = "xz")
rm(macsaude, micibge, munici, regmetr, regsaude)

# x = munici[!munici$CO_MUNICIP %in% regiao$CO_MUNICIP, ]
# x

usethis::use_data(regiao, overwrite = TRUE)
