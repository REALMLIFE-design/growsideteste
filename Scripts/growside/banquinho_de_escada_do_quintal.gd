class_name BanquinhoDeEscadaDoQuintal
extends RefCounted

## Fatia 1921: o banquinho de escada do quintal servia de degrau pro telhado da molecada e a visita que subia no banquinho de escada do quintal descia com a história nova da rua e cada visita rendia prata

const PRECO_banquinhoescada := 4612
const GORJETA_banquinhoescada := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_banquinhoescada)
	comprada = true

static func gorjeta_banquinhoescada() -> int:
	return GORJETA_banquinhoescada if comprada else 0
