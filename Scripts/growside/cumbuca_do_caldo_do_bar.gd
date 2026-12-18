class_name CumbucaDoCaldoDoBar
extends RefCounted

## Fatia 2938: a cumbuca do caldo do bar de barro escuro era servida no fim da noite fria e a visita que tomou o caldo na cumbuca secou o cabelo da chuva junto e cada visita rendia prata

const PRECO_CUMBUCACALDO := 7663
const GORJETA_CUMBUCACALDO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CUMBUCACALDO)
	comprada = true

static func gorjeta_cumbucacaldo() -> int:
	return GORJETA_CUMBUCACALDO if comprada else 0
