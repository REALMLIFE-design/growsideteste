class_name CalculadoraDoCaixaDoPonto
extends RefCounted

## Fatia 1952: a calculadora do caixa do ponto estalava os números do fechar da noite no balcão do caixa e a visita que ouvia a calculadora do caixa do ponto esperava o troco sem correria e cada visita rendia prata

const PRECO_calculadoracaixa := 4705
const GORJETA_calculadoracaixa := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_calculadoracaixa)
	comprada = true

static func gorjeta_calculadoracaixa() -> int:
	return GORJETA_calculadoracaixa if comprada else 0
