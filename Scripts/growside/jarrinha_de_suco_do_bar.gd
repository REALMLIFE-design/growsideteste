class_name JarrinhaDeSucoDoBar
extends RefCounted

## Fatia 1573: a jarrinha de suco do bar servia o suco de graviola da manhã e a visita que tomava o suco da jarrinha pedia o copo cheio até a borda e cada visita rendia prata

const PRECO_suco := 3568
const GORJETA_suco := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_suco)
	comprada = true

static func gorjeta_suco() -> int:
	return GORJETA_suco if comprada else 0
