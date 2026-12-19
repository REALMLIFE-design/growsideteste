class_name CanecoDeEstanhoDoBar
extends RefCounted

## Fatia 2873: o caneco de estanho do bar brilhava no dia da festa da vila na prateleira de cima e a visita que erguia o caneco de estanho brindava a festa do padroeiro e cada visita rendia prata

const PRECO_CANECOESTANHO := 7468
const GORJETA_CANECOESTANHO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CANECOESTANHO)
	comprada = true

static func gorjeta_canecoestanho() -> int:
	return GORJETA_CANECOESTANHO if comprada else 0
