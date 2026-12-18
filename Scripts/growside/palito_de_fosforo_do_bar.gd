class_name PalitoDeFosforoDoBar
extends RefCounted

## Fatia 2818: o palito de fosforo do bar servia de conta na mesa de bico e a visita que acertava o palito de fosforo em pé ganhava a dose da aposta e cada visita rendia prata

const PRECO_PALITOFOSFORO := 7303
const GORJETA_PALITOFOSFORO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PALITOFOSFORO)
	comprada = true

static func gorjeta_palitofosforo() -> int:
	return GORJETA_PALITOFOSFORO if comprada else 0
