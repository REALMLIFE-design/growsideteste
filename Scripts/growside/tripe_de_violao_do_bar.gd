class_name TripéDeViolãoDoBar
extends RefCounted

## Fatia 1578: o tripé de violão do bar esperava a roda de samba da sexta e a visita que pegava o violão do tripé virava a noite em serenata e cada visita rendia prata

const PRECO_violao := 3583
const GORJETA_violao := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_violao)
	comprada = true

static func gorjeta_violao() -> int:
	return GORJETA_violao if comprada else 0
