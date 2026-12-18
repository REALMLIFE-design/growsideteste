class_name EscorredorDeLoucaDoPonto
extends RefCounted

## Fatia 1342: o escorredor de lata ao lado da pia do ponto secava a xícara do café coado e a visita que tomava na xícara de louça antiga se sentia na casa da avó e cada visita rendia prata

const PRECO_ESCORREDOR := 2875
const GORJETA_ESCORREDOR := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_ESCORREDOR)
	comprada = true

static func gorjeta_escorredor() -> int:
	return GORJETA_ESCORREDOR if comprada else 0
