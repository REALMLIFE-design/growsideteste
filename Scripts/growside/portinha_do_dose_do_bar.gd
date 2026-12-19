class_name PortinhaDoDoseDoBar
extends RefCounted

## Fatia 3073: a portinha do dose do bar de madeira deslizante media a dose na prateleira sem medir duas vezes e a visita que fechou a portinha do dose recebeu a dose cheia da medida e cada visita rendia prata

const PRECO_PORTINHADOSE := 8068
const GORJETA_PORTINHADOSE := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PORTINHADOSE)
	comprada = true

static func gorjeta_portinhadose() -> int:
	return GORJETA_PORTINHADOSE if comprada else 0
