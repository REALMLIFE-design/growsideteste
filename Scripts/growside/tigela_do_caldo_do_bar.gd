class_name TigelaDoCaldoDoBar
extends RefCounted

## Fatia 3098: a tigela do caldo do bar de boca larga servia a sopa da noite sem esfriar no caminho e a visita que recebeu a tigela do caldo soprou o vapor da cozinha antes da colher e cada visita rendia prata

const PRECO_TIGELACALDO := 8143
const GORJETA_TIGELACALDO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_TIGELACALDO)
	comprada = true

static func gorjeta_tigelacaldo() -> int:
	return GORJETA_TIGELACALDO if comprada else 0
