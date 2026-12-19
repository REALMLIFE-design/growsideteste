class_name BancadaDeVasosDoQuintal
extends RefCounted

## Fatia 1561: a bancada de vasos do quintal arrumava os vasos das mudas do ano e a visita que levava o vaso da muda voltava com a flor nascida e cada visita rendia prata

const PRECO_vasos := 3532
const GORJETA_vasos := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_vasos)
	comprada = true

static func gorjeta_vasos() -> int:
	return GORJETA_vasos if comprada else 0
