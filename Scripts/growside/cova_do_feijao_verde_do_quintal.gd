class_name CovaDoFeijaoVerdeDoQuintal
extends RefCounted

## Fatia 2996: a cova do feijao verde do quintal dava o punhado do refogado da semana e a visita que colheu o feijao verde da cova levou a vagem tenra pro almoço e cada visita rendia prata

const PRECO_COVAFEIJAOVERDE := 7837
const GORJETA_COVAFEIJAOVERDE := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_COVAFEIJAOVERDE)
	comprada = true

static func gorjeta_covafeijaoverde() -> int:
	return GORJETA_COVAFEIJAOVERDE if comprada else 0
