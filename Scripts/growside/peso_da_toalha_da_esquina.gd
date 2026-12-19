class_name PesoDaToalhaDaEsquina
extends RefCounted

## Fatia 3184: peso de chumbo que segura a toalha quando o vento vira

const PRECO_PESOTOALHA := 8401
const GORJETA_PESOTOALHA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PESOTOALHA)
	comprada = true

static func gorjeta_pesotoalha() -> int:
	return GORJETA_PESOTOALHA if comprada else 0
