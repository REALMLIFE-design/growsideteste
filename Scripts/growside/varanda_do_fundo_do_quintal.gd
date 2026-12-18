class_name VarandaDoFundoDoQuintal
extends RefCounted

## Fatia 1976: a varanda do fundo do quintal pegava a brisa do fim de tarde com a cadeira de palha de sempre e a visita que sentava na varanda do fundo do quintal via o sol cair sem pressa e cada visita rendia prata

const PRECO_VARANDAFUNDO := 4777
const GORJETA_VARANDAFUNDO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_VARANDAFUNDO)
	comprada = true

static func gorjeta_varandafundo() -> int:
	return GORJETA_VARANDAFUNDO if comprada else 0
