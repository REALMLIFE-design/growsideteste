class_name CampainhaDeCordaDoPonto
extends RefCounted

## Fatia 2787: a campainha de corda do ponto puxava a sineta da portinhola e a visita que puxava a corda da campainha ouvia o tinido faminto da hora e cada visita rendia prata

const PRECO_CAMPAINHA := 7210
const GORJETA_CAMPAINHA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CAMPAINHA)
	comprada = true

static func gorjeta_campainha() -> int:
	return GORJETA_CAMPAINHA if comprada else 0
