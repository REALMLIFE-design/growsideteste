class_name GatoPintadoDaEsquina
extends RefCounted

## Fatia 1899: o gato pintado da esquina dormia no muro do meio-dia e acordava pro pão da padaria e a molecada que fazia carinho no gato pintado da esquina ganhava o ronronar da tarde e cada visita rendia prata

const PRECO_gatopintado := 4546
const GORJETA_gatopintado := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_gatopintado)
	comprada = true

static func gorjeta_gatopintado() -> int:
	return GORJETA_gatopintado if comprada else 0
