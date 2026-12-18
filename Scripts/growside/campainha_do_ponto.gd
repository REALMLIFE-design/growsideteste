class_name CampainhaDoPonto
extends RefCounted

## Fatia 1477: a campainha de sino na porta do ponto avisava a chegada e a visita que puxava a campainha entrava com o sino tocando e o dono já preparava o café e cada visita rendia prata

const PRECO_campainha := 3280
const GORJETA_campainha := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_campainha)
	comprada = true

static func gorjeta_campainha() -> int:
	return GORJETA_campainha if comprada else 0
