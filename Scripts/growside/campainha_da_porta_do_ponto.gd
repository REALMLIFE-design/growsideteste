class_name CampainhaDaPortaDoPonto
extends RefCounted

## Fatia 1997: a campainha da porta do ponto tocava o timbre do vidro quando a sineta girava e a visita que entrou pela campainha da porta do ponto foi recebida com o bom dia do dono e cada visita rendia prata

const PRECO_CAMPAINHAPORTA := 4840
const GORJETA_CAMPAINHAPORTA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CAMPAINHAPORTA)
	comprada = true

static func gorjeta_campainhaporta() -> int:
	return GORJETA_CAMPAINHAPORTA if comprada else 0
