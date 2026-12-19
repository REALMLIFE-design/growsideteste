class_name PranchaDoPonto
extends RefCounted

## Fatia 3629: Prancha do Ponto, A prancha do ponto de venda guiava o passageiro ate a plataforma..

const PRECO_PLATAFORMA := 9292
const GORJETA_PLATAFORMA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PLATAFORMA)
	comprada = true

static func gorjeta_plataforma() -> int:
	return GORJETA_PLATAFORMA if comprada else 0
