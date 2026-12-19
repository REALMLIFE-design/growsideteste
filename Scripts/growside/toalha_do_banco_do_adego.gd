class_name ToalhaDoBancoDoAdego
extends RefCounted

## Fatia 2970: a toalha do banco do adego de pano xadrez cobria o banco da frente da loja e a visita que sentou na toalha do banco tomou a cadeira de honra do balcão e cada visita rendia prata

const PRECO_TOALHABANCO := 7759
const GORJETA_TOALHABANCO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_TOALHABANCO)
	comprada = true

static func gorjeta_toalhabanco() -> int:
	return GORJETA_TOALHABANCO if comprada else 0
