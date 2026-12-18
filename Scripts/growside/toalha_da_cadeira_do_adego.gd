class_name ToalhaDaCadeiraDoAdego
extends RefCounted

## Fatia 3095: a toalha da cadeira do adego de chita florida forrava o assento da janela da tarde e a visita que sentou na toalha da cadeira ficou pro futebol do rádio e cada visita rendia prata

const PRECO_TOALHACADEIRA := 8134
const GORJETA_TOALHACADEIRA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_TOALHACADEIRA)
	comprada = true

static func gorjeta_toalhacadeira() -> int:
	return GORJETA_TOALHACADEIRA if comprada else 0
