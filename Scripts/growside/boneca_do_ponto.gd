class_name BonecaDoPonto
extends RefCounted

## Fatia 2687: a boneca do ponto de pano remendado, doudida que a filha do dono deixou na cadeira de esperar

const PRECO_BONECA := 6910
const GORJETA_BONECA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_BONECA)
	comprada = true

static func gorjeta_boneca() -> int:
	return GORJETA_BONECA if comprada else 0
