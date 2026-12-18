class_name CanoaDasFrutasDaEsquina
extends RefCounted

## Fatia 2909: a canoa das frutas da esquina de madeira funda sustentava a banana da semana e a visita que cheirou a manga na canoa das frutas levou a fruta do dia e cada visita rendia prata

const PRECO_CANOAFRUTAS := 7576
const GORJETA_CANOAFRUTAS := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CANOAFRUTAS)
	comprada = true

static func gorjeta_canoafrutas() -> int:
	return GORJETA_CANOAFRUTAS if comprada else 0
