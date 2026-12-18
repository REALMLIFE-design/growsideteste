class_name CercadoDasGalinhasDoQuintal
extends RefCounted

## Fatia 2066: o cercado das galinhas do quintal reteve a fuga da tarde com a tela esticada de sempre e a visita que soltou o milho no cercado das galinhas do quintal e cada visita rendia prata

const PRECO_CERCADOGALINHAS := 5047
const GORJETA_CERCADOGALINHAS := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CERCADOGALINHAS)
	comprada = true

static func gorjeta_ercadogalinhas() -> int:
	return GORJETA_CERCADOGALINHAS if comprada else 0
