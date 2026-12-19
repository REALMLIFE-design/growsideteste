class_name SinaleiraDeEmbarqueDoPonto
extends RefCounted

## Fatia 3854: Sinaleira de Embarque do Ponto, A sinaleira de embarque do ponto de venda organizava as saidas..

const PRECO_SINALEIRA_EMBARQUE := 9517
const GORJETA_SINALEIRA_EMBARQUE := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_SINALEIRA_EMBARQUE)
	comprada = true

static func gorjeta_sinaleira_embarque() -> int:
	return GORJETA_SINALEIRA_EMBARQUE if comprada else 0
