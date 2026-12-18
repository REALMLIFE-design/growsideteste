class_name EmpenadeiraDoPonto
extends RefCounted

## Fatia 2297: empenadeira do ponto que virava o jogo da tarde e cada visita rendia prata

const PRECO_EMPENADEIRA := 5740
const GORJETA_EMPENADEIRA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_EMPENADEIRA)
	comprada = true

static func gorjeta_empenadeira() -> int:
	return GORJETA_EMPENADEIRA if comprada else 0
