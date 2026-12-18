class_name MoedaDaSortDoPonto
extends RefCounted

## Fatia 2682: a moeda da sort do ponto escondida embaixo do tapete, amuleto que o dono jurava garantir o ultimo carro

const PRECO_MOEDASORT := 6895
const GORJETA_MOEDASORT := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_MOEDASORT)
	comprada = true

static func gorjeta_moedasort() -> int:
	return GORJETA_MOEDASORT if comprada else 0
