class_name MoitaDoQuintal
extends RefCounted

## Fatia 1691: a moita do quintal escondia o ninho da sabiá perto do muro e a visita que achava a moita do quintal ganhava o segredo da casa e cada visita rendia prata

const PRECO_moita := 3922
const GORJETA_moita := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_moita)
	comprada = true

static func gorjeta_moita() -> int:
	return GORJETA_moita if comprada else 0
