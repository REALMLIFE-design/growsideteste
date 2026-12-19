class_name SifaoDeCervejaDoBar
extends RefCounted

## Fatia 1378: o sifão de cerveja atrás do balcão do bar enche a caneca da roda sem espuma demais e a visita que puxava o sifão ganhava respeito da fila e cada visita rendia prata

const PRECO_SIFAO := 2983
const GORJETA_SIFAO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_SIFAO)
	comprada = true

static func gorjeta_sifao() -> int:
	return GORJETA_SIFAO if comprada else 0
