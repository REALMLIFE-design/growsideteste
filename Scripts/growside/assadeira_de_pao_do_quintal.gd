class_name AssadeiraDePaoDoQuintal
extends RefCounted

## Fatia 3638: Assadeira de Pao do Quintal, A assadeira de pao do quintal levava o pao quentinho para a mesa da visita..

const PRECO_ASSADEIRA := 9301
const GORJETA_ASSADEIRA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_ASSADEIRA)
	comprada = true

static func gorjeta_assadeira() -> int:
	return GORJETA_ASSADEIRA if comprada else 0
