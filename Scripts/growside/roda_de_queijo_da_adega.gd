class_name RodaDeQueijoDaAdega
extends RefCounted

## Fatia 2695: a roda de queijo da adega pendurada no gancho, queijo curado que o dono cortava uma fatia por semana

const PRECO_RODAQUEIJO := 6934
const GORJETA_RODAQUEIJO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_RODAQUEIJO)
	comprada = true

static func gorjeta_rodaqueijo() -> int:
	return GORJETA_RODAQUEIJO if comprada else 0
