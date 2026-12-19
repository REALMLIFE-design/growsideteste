class_name GuardanapoDePapelDoBar
extends RefCounted

## Fatia 2103: o guardanapo de papel do bar anotou a conta da mesa com o risco de caneta de sempre e o fregues que amassou o guardanapo de papel do bar e cada visita rendia prata

const PRECO_GUADAPAPEL := 5158
const GORJETA_GUADAPAPEL := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_GUADAPAPEL)
	comprada = true

static func gorjeta_guadapapel() -> int:
	return GORJETA_GUADAPAPEL if comprada else 0
