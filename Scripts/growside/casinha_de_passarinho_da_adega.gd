class_name CasinhaDePassarinhoDaAdega
extends RefCounted

## Fatia 2330: casinha de passarinho abrigava o bento e cada visita rendia prata

const PRECO_CASINHAPAS := 5839
const GORJETA_CASINHAPAS := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CASINHAPAS)
	comprada = true

static func gorjeta_casinhapas() -> int:
	return GORJETA_CASINHAPAS if comprada else 0
