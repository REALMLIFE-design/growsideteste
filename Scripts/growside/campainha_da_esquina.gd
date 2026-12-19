class_name CampainhaDaEsquina
extends RefCounted

## Fatia 1304: a campainha de metal no muro da esquina avisava a chegada do vizinho e o toque curto chamava todo mundo pra janela e cada visita rendia prata

const PRECO_CAMPAINHA := 2761
const GORJETA_CAMPAINHA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CAMPAINHA)
	comprada = true

static func gorjeta_campainha() -> int:
	return GORJETA_CAMPAINHA if comprada else 0
