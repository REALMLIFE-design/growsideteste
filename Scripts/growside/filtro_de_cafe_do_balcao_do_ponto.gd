class_name FiltroDeCaféDoBalcãoDoPonto
extends RefCounted

## Fatia 1427: o filtro de pano pendurado na borda do balcão do ponto passava o café do dia inteiro e a visita que cheirava o pano molhado já puxava a cadeira e cada visita rendia prata

const PRECO_filtrocafe := 3130
const GORJETA_filtrocafe := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_filtrocafe)
	comprada = true

static func gorjeta_filtrocafe() -> int:
	return GORJETA_filtrocafe if comprada else 0
