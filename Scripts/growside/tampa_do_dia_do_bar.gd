class_name TampaDoDiaDoBar
extends RefCounted

## Fatia 3163: a tampa do dia do bar de prato rachado cobria a cumbuca do dia até a hora do almoço da casa e a visita que ergueu a tampa do dia anunciou o prato pra fila da rua e cada visita rendia prata

const PRECO_TAMPADIA := 8338
const GORJETA_TAMPADIA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_TAMPADIA)
	comprada = true

static func gorjeta_tampadia() -> int:
	return GORJETA_TAMPADIA if comprada else 0
