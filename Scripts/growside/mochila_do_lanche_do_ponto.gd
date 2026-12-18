class_name MochilaDoLancheDoPonto
extends RefCounted

## Fatia 3017: a mochila do lanche do ponto de lona rasgada guardava o sanduiche da viagem longa e a visita que partiu o lanche da mochila na metade ganhou a história do colega inteira e cada visita rendia prata

const PRECO_MOCHILALANCHE := 7900
const GORJETA_MOCHILALANCHE := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_MOCHILALANCHE)
	comprada = true

static func gorjeta_mochilalanche() -> int:
	return GORJETA_MOCHILALANCHE if comprada else 0
