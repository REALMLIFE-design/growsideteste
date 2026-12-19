class_name ControleDePortariaDoPonto
extends RefCounted

## Fatia 3746: Controle de Portaria do Ponto, O controle de portaria do ponto de venda registrava a entrada dos passageiros..

const PRECO_PORTARIA := 9409
const GORJETA_PORTARIA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PORTARIA)
	comprada = true

static func gorjeta_portaria() -> int:
	return GORJETA_PORTARIA if comprada else 0
