class_name PosteDoOnibusDaEsquina
extends RefCounted

## Fatia 2789: o poste do onibus da esquina marcava o ponto com a plaquinha enferrujada e a visita que esperava o onibus no poste dividia o banco de pedra com o vizinho e cada visita rendia prata

const PRECO_POSTEONIBUS := 7216
const GORJETA_POSTEONIBUS := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_POSTEONIBUS)
	comprada = true

static func gorjeta_posteonibus() -> int:
	return GORJETA_POSTEONIBUS if comprada else 0
