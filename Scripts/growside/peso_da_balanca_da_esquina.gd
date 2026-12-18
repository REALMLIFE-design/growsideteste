class_name PesoDaBalancaDaEsquina
extends RefCounted

## Fatia 3054: o peso da balanca da esquina de ferro gasto era o fiel da banca da fruta e a visita que conferiu o peso da balanca pagou sem discutir um grama e cada visita rendia prata

const PRECO_PESOBALANCA := 8011
const GORJETA_PESOBALANCA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PESOBALANCA)
	comprada = true

static func gorjeta_pesobalanca() -> int:
	return GORJETA_PESOBALANCA if comprada else 0
