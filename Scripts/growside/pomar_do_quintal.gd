class_name PomarDoQuintal
extends RefCounted

## Fatia 1476: o pomar no fundo do quintal dava manga, jambo e caju e a visita que passeava no pomar saía com o camisa cheiro de fruta e sacola cheia e cada visita rendia prata

const PRECO_pomar := 3277
const GORJETA_pomar := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_pomar)
	comprada = true

static func gorjeta_pomar() -> int:
	return GORJETA_pomar if comprada else 0
