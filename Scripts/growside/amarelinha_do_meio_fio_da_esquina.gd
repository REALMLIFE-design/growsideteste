class_name AmarelinhaDoMeioFioDaEsquina
extends RefCounted

## Fatia 1939: a amarelinha do meio-fio da esquina pintava a calçada com o giz da tarde e a molecada que jogava na amarelinha do meio-fio da esquina saltava até o céu da palavra e cada visita rendia prata

const PRECO_amarelinha := 4666
const GORJETA_amarelinha := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_amarelinha)
	comprada = true

static func gorjeta_amarelinha() -> int:
	return GORJETA_amarelinha if comprada else 0
