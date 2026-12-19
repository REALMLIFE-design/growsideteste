class_name SuporteDeGuardaChuvaDoPonto
extends RefCounted

## Fatia 2277: suporte de guarda chuva que esperava a chuva da tarde e cada visita rendia prata

const PRECO_SUPGUARDA := 5680
const GORJETA_SUPGUARDA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_SUPGUARDA)
	comprada = true

static func gorjeta_supguarda() -> int:
	return GORJETA_SUPGUARDA if comprada else 0
