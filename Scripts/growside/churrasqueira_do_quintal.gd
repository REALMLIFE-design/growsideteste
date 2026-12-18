class_name ChurrasqueiraDoQuintal
extends RefCounted

## Fatia 1496: a churrasqueira de tijolo no quintal sediava o churrasco de domingo e a visita que chegava com o carvão virava sócio do espeto e da conversa e cada visita rendia prata

const PRECO_churrasqueira := 3337
const GORJETA_churrasqueira := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_churrasqueira)
	comprada = true

static func gorjeta_churrasqueira() -> int:
	return GORJETA_churrasqueira if comprada else 0
