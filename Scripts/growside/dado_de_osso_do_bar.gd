class_name DadoDeOssoDoBar
extends RefCounted

## Fatia 2078: o dado de osso do bar rolou a aposta da mesa com o canto gasto de sempre e o fregues que jogou o dado de osso do bar e cada visita rendia prata

const PRECO_DADOSSO := 5083
const GORJETA_DADOSSO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_DADOSSO)
	comprada = true

static func gorjeta_dadosso() -> int:
	return GORJETA_DADOSSO if comprada else 0
