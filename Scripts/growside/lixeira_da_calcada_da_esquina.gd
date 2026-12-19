class_name LixeiraDaCalçadaDaEsquina
extends RefCounted

## Fatia 1504: a lixeira pintada de amarelo na calçada da esquina era a lixeira mais educada da vila e a visita que jogava o papel na lixeira ouvia o obrigado da placa e cada visita rendia prata

const PRECO_lixeira := 3361
const GORJETA_lixeira := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_lixeira)
	comprada = true

static func gorjeta_lixeira() -> int:
	return GORJETA_lixeira if comprada else 0
