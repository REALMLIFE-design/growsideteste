class_name EscadaDeManutencaoDoPonto
extends RefCounted

## Fatia 3849: Escada de Manutencao do Ponto, A escada de manutencao do ponto de venda atingia os paineis altos..

const PRECO_MANUTENCAO := 9512
const GORJETA_MANUTENCAO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_MANUTENCAO)
	comprada = true

static func gorjeta_manutencao() -> int:
	return GORJETA_MANUTENCAO if comprada else 0
