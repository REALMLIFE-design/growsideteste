class_name GamelaDasFrutasDaEsquina
extends RefCounted

## Fatia 2919: a gamela das frutas da esquina de madeira cavada amontuava o mamao do dia e a visita que mexeu na gamela das frutas achou a fruta madura do fundo e cada visita rendia prata

const PRECO_GAMELAFRUTAS := 7606
const GORJETA_GAMELAFRUTAS := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_GAMELAFRUTAS)
	comprada = true

static func gorjeta_gamelafrutas() -> int:
	return GORJETA_GAMELAFRUTAS if comprada else 0
