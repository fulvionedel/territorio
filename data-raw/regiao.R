#' @title Script -- Dados territoriais do SUS
#' @description Sintaxe para ler os arquivos com os territórios do SUS.
#' @format Um \code{data.frame} com 5.631 observações e 30 variáveis, contendo a base territorial com nomes e códigos do IBGE de municípios e regiões administrativas e de saúde brasileiras definidas usadas pelo DATASUS
#' @source Departamento de Informática do SUS -- DATASUS, ftp://ftp.datasus.gov.br/territorio/tabelas/base_territorial.zip
#'
#'
# Baixar os arquivos
#
base_territorial = tempfile()
download.file("ftp://ftp.datasus.gov.br/territorio/tabelas/2026/06-base_territorial_jun26.zip", base_territorial)

# Listar os arquivos compactados
unzip(base_territorial, list = T)

# Os municípios com suas informações
munici <- read.csv2(unz(base_territorial, "tb_municip.csv"))

# Tabelas de relacionamento de códigos do município e agrupamentos maiores
rlmacsaude <- read.csv2(unz(base_territorial, "rl_municip_macsaud.csv"))
rlmicibge  <- read.csv2(unz(base_territorial, "rl_municip_micibge.csv"))
rlregmetr  <- read.csv2(unz(base_territorial, "rl_municip_regmetr.csv"))
rlregsaude <- read.csv2(unz(base_territorial, "rl_municip_regsaud.csv"))

# Bancos com os nomes dos agrupamentos maiores

macsaude <- read.csv2(unz(base_territorial, "tb_macsaud.csv"))
# macsaude = droplevels(macsaude[macsaude$CO_STATUS == "ATIVO", c(1,3)])
macsaude = macsaude[, c(1,3)]
names(macsaude)[2] = "nomemacsaude"

micibge <- read.csv2(unz(base_territorial, "tb_micibge.csv"))
micibge = micibge[, c(1,3)]
names(micibge)[2] = "nomemicibge"

regmetr <- read.csv2(unz(base_territorial, "tb_regmetr.csv"))
regmetr = regmetr[, c(1,4)]
names(regmetr)[2] = "nomeregmetr"
# Corrige diferença de nomes:
names(rlregmetr)[2] <- names(regmetr)[1]

regsaude <- read.csv(unz(base_territorial, "tb_regsaud.csv"))
regsaude = regsaude[, c(1,3)]
names(regsaude)[2] = "nomeregsaude"

# Juntar os códigos dos agrupamentos maiores com seus nomes
macsaude = merge(rlmacsaude, macsaude)
micibge = merge(rlmicibge, micibge, all.x = T)
regmetr = merge(rlregmetr, regmetr)
regsaude = merge(rlregsaude, regsaude, )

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
regiao = regiao[ , c(1,13,2:12, 14:34)]

usethis::use_data(regiao, overwrite = TRUE)
rm(macsaude, micibge, munici, regmetr, regsaude)
# unlink(c('rl*', 'tb_*'))
# x = munici[!munici$CO_MUNICIP %in% regiao$CO_MUNICIP, ]
# x
