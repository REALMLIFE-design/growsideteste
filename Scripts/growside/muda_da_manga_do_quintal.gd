class_name MudaDaMangaDoQuintal
extends RefCounted

## Fatia 2821: a muda da manga do quintal crescia na lata de goiabada do engradado e a visita que regava a muda da manga levava a promessa da manga do ano que vem e cada visita rendia prata

const PRECO_MUDA := 7312
const GORJETA_MUDA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_MUDA)
	comprada = true

static func gorjeta_muda() -> int:
	return GORJETA_MUDA if comprada else 0
