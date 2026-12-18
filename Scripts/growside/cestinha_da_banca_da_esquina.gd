class_name CestinhaDaBancaDaEsquina
extends RefCounted

## Fatia 2904: a cestinha da banca da esquina de tapecaria guardava o troco do dia e a visita que recebeu o troco da cestinha da banca voltou no outro dia pela conversa e cada visita rendia prata

const PRECO_CESTINHABANCA := 7561
const GORJETA_CESTINHABANCA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CESTINHABANCA)
	comprada = true

static func gorjeta_cestinhabanca() -> int:
	return GORJETA_CESTINHABANCA if comprada else 0
