## ----include = FALSE----------------------------------------------------------
knitr::opts_chunk$set(
  collapse = TRUE,
  comment = "#>"
)

## ----setup--------------------------------------------------------------------
library(rcolapi)

## ----eval = FALSE-------------------------------------------------------------
# # Verificación depurada de 1 o más especies (9 columnas)
# col_check_name(c("Werneria nubigena", "Panthera leo", "Schinus molle"))
# 
# # Coincidencia detallada con clasificación
# col_match("Panthera leo")
# 
# # Inspeccionar candidatos homónimos
# col_match_verbose("Oenanthe")
# 
# # Búsqueda masiva en paralelo
# col_match_checklist(c("Panthera leo", "Bufo bufo", "Abies alba"))

## ----eval = FALSE-------------------------------------------------------------
# # Jerarquía taxonómica en formato Ancho o Largo
# col_classification("Schinus molle", wide = TRUE)
# 
# # Sinónimos taxonómicos para múltiples especies
# col_synonyms(c("Werneria nubigena", "Panthera leo"))
# 
# # Nombres comunes con trazabilidad de especies (columna scientific_name)
# col_vernacular(c("Werneria nubigena", "Panthera leo"))
# 
# # Distribución geográfica oficial en formato tidy
# col_distribution(c("Werneria nubigena", "Schinus molle"))

## ----eval = FALSE-------------------------------------------------------------
# # Nodos raíz del árbol (Reinos / Dominios)
# raices <- col_tree()
# 
# # Hijos taxonómicos directos
# col_children("Panthera")
# 
# # Búsqueda por texto libre
# col_usage_search("Felidae", rank = "species")

## ----eval = FALSE-------------------------------------------------------------
# clb_parse_name("Abies alba Mill. var. alpina")

## ----eval = FALSE-------------------------------------------------------------
# lote <- col_match_checklist(c("Panthera leo", "Schinus molle"))
# fallidos <- lote[is.na(lote$match), ]
# sin_coincidencia <- lote[!is.na(lote$match) & !lote$match, ]
# coincidencias <- lote[!is.na(lote$match) & lote$match, ]
# fallidos[c("verbatim_name", "error")]

## ----eval = FALSE-------------------------------------------------------------
# especies <- c("Panthera leo", "Schinus molle")
# distribucion <- col_distribution(especies)
# distribucion$nombre_consultado <- especies[distribucion$input_row]
# col_distribution(especies, full = TRUE)
# 
# # Clasificación desde un ID o una tabla de verificación
# col_classification("4CGXP", wide = TRUE)
# verificado <- col_check_name("Schinus molle")
# col_classification(verificado, wide = TRUE)
# 
# # Lista de respuestas completas, una por entrada
# respuestas <- col_usage(especies, .raw = TRUE)
# respuestas[[1]]

