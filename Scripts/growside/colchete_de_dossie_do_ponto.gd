class_name ColcheteDeDossieDoPonto
extends RefCounted

## Fatia 2087: o colchete de dossie do ponto prendeu a papelada do dia com a mola cansada de sempre e a visita que folheou o colchete de dossie do ponto e cada visita rendia prata

const PRECO_COLDOSSIE := 5110
const GORJETA_COLDOSSIE := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_COLDOSSIE)
	comprada = true

static func gorjeta_coldossie() -> int:
	return GORJETA_COLDOSSIE if comprada else 0
