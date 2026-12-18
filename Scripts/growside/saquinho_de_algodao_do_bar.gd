class_name SaquinhoDeAlgodaoDoBar
extends RefCounted

## Fatia 1918: o saquinho de algodão do bar limpava o copo na dúvida da rodada e o fregues que recebia o saquinho de algodão do bar brindava na confiança da casa e cada visita rendia prata

const PRECO_saquinhoalgodao := 4603
const GORJETA_saquinhoalgodao := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_saquinhoalgodao)
	comprada = true

static func gorjeta_saquinhoalgodao() -> int:
	return GORJETA_saquinhoalgodao if comprada else 0
