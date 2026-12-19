class_name CovaDoPequiDoQuintal
extends RefCounted

## Fatia 3356: Cova do pequizeiro no quintal, fruta de espinho por fora e ouro por dentro, comido com cuidado.

const PRECO_COVAPEQUI := 8917
const GORJETA_COVAPEQUI := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_COVAPEQUI)
	comprada = true

static func gorjeta_covapequi() -> int:
	return GORJETA_COVAPEQUI if comprada else 0
