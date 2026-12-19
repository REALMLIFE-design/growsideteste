class_name LancheDaMetadeDoPonto
extends RefCounted

## Fatia 2992: o lanche da metade do ponto era a regra da fila quem tinha lanche partia com o vizinho do banco e a visita que dividiu o lanche da metade ganhou a amizade da linha inteira e cada visita rendia prata

const PRECO_LANCHEMETADE := 7825
const GORJETA_LANCHEMETADE := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_LANCHEMETADE)
	comprada = true

static func gorjeta_lanchemetade() -> int:
	return GORJETA_LANCHEMETADE if comprada else 0
