class_name MoedaDaSorteDoPonto
extends RefCounted

## Fatia 2367: Moeda da sorte polida no balcao do ponto e cada visita rendia prata

const PRECO_moedasorte := 5950
const GORJETA_moedasorte := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_moedasorte)
	comprada = true

static func gorjeta_moedasorte() -> int:
	return GORJETA_moedasorte if comprada else 0
